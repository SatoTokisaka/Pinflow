class PinsController < ApplicationController
  before_action :set_pin, only: %i[ show edit update destroy ]
  before_action :authenticate_user!, only: %i[ create edit destroy update]

  layout :show_layout
  # GET /pins or /pins.json
  def index
    @pins = Pin.all.order(created_at: :desc)
  end

  # GET /pins/1 or /pins/1.json
  def show
    @pin = Pin.friendly.find(params[:id])

    @related_pins = Pin.where.not(id: @pin.id)
  end

  # GET /pins/new
  def new
    @pin = Pin.new
  end

  # GET /pins/1/edit
  def edit
  end

  # POST /pins or /pins.json
  def create
    @pin = current_user.pins.new(pin_params)

    respond_to do |format|
      if @pin.save
        format.html { redirect_to @pin, notice: "Pin was successfully created." }
        format.json { render :show, status: :created, location: @pin }
      else
        format.html { render :new, status: :unprocessable_entity }
        format.json { render json: @pin.errors, status: :unprocessable_entity }
      end
    end
  end

  # PATCH/PUT /pins/1 or /pins/1.json
  def update
    respond_to do |format|
      if @pin.update(pin_params)
        format.html { redirect_to @pin, notice: "Pin was successfully updated.", status: :see_other }
        format.json { render :show, status: :ok, location: @pin }
      else
        format.html { render :edit, status: :unprocessable_entity }
        format.json { render json: @pin.errors, status: :unprocessable_entity }
      end
    end
  end

  # DELETE /pins/1 or /pins/1.json
  def destroy
    @pin.destroy!

    respond_to do |format|
      format.html { redirect_to pins_path, notice: "Pin was successfully destroyed.", status: :see_other }
      format.json { head :no_content }
    end
  end

  private

    def show_layout
      action_name == "show"?"pin_show":"application"
    end
    # Use callbacks to share common setup or constraints between actions.
    def set_pin
      @pin = Pin.friendly.find(params.expect(:id))
    end

    # Only allow a list of trusted parameters through.
    def pin_params
      params.expect(pin: [ :title, :body, :image, :video, :avatar ])
    end
end
