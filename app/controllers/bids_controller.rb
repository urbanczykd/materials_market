class BidsController < ApplicationController
  before_action :set_hardware

  def create
    if @hardware.closed?
      return redirect_to @hardware, alert: "This deal is closed and no longer accepting bids."
    end

    @bid = @hardware.bids.build(bid_params)
    if @bid.save
      respond_to do |format|
        format.turbo_stream
        format.html { redirect_to @hardware, notice: "Bid submitted!" }
      end
    else
      respond_to do |format|
        format.turbo_stream { render turbo_stream: turbo_stream.replace("bid_form", partial: "hardwares/bid_form", locals: { hardware: @hardware, bid: @bid }) }
        format.html { redirect_to @hardware, alert: "Bid could not be submitted." }
      end
    end
  end

  private

  def set_hardware
    @hardware = Hardware.find(params[:hardware_id])
  end

  def bid_params
    params.require(:bid).permit(
      :price,
      contact_detail_attributes: [ :name, :address, :phone, :email ]
    )
  end
end
