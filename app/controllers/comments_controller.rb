class CommentsController < ApplicationController
  before_action :set_pin
  before_action :authenticate_user!
  before_action :set_comment, only: :destroy

  def create
    @comment = @pin.comments.build(comment_params)
    @comment.user = current_user

    if @comment.save
      respond_to do |format|
        format.turbo_stream { render :update }
        format.html { redirect_to @pin }
      end
    else
      redirect_to @pin, alert: "Comment cannot be empty"
    end
  end

  def destroy
    return head :forbidden unless @comment.user == current_user

    @comment.destroy

    respond_to do |format|
      format.turbo_stream { render :update }
      format.html { redirect_to @pin }
    end
  end

  private

  def set_pin
    @pin = Pin.friendly.find(params[:pin_id])
  end

  def set_comment
    @comment = @pin.comments.find(params[:id])
  end

  def comment_params
    params.require(:comment).permit(:body)
  end
end
