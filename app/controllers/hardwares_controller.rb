class HardwaresController < ApplicationController
  before_action :set_hardware, only: [ :show, :edit, :update, :destroy, :close ]

  def index
    @hardwares = Hardware.open.includes(:contact_detail).order(created_at: :desc)
  end

  def show
    @bids = @hardware.bids.includes(:contact_detail).order(price: :asc)
    @bid = Bid.new
    @bid.build_contact_detail
  end

  def new
    @hardware = Hardware.new
    @hardware.build_contact_detail
  end

  def create
    @hardware = Hardware.new(hardware_params)
    if @hardware.save
      redirect_to @hardware, notice: "Hardware listing created."
    else
      render :new, status: :unprocessable_entity
    end
  end

  def edit
    @hardware.build_contact_detail unless @hardware.contact_detail
  end

  def update
    if @hardware.update(hardware_params)
      redirect_to @hardware, notice: "Hardware listing updated."
    else
      render :edit, status: :unprocessable_entity
    end
  end

  def close
    @hardware.closed!
    redirect_to @hardware, notice: "Deal closed successfully."
  end

  def destroy
    @hardware.destroy
    redirect_to hardwares_path, notice: "Hardware listing deleted."
  end

  private

  def set_hardware
    @hardware = Hardware.find(params[:id])
  end

  def hardware_params
    params.require(:hardware).permit(
      :title, :body, :quantity, :quantity_unit,
      contact_detail_attributes: [ :id, :name, :address, :phone, :email ]
    )
  end
end
