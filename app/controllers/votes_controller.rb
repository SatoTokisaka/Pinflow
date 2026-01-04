class VotesController < ApplicationController
  before_action :authenticate_user!
  before_action :set_pin

  def like
    @pin.liked_by(current_user) unless current_user.voted_for?(@pin)

    respond_to do |format|
      format.turbo_stream { render :update }
      format.html { redirect_to @pin }
    end
  end

  def destroy
    @pin.unliked_by(current_user) if current_user.voted_for?(@pin)

    respond_to do |format|
      format.turbo_stream { render :update }
      format.html { redirect_to @pin }
    end
  end

  private

  def set_pin
    @pin = Pin.friendly.find(params[:pin_id])
  end
end
