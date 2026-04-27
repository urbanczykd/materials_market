ENV["RAILS_ENV"] ||= "test"
require_relative "../config/environment"
require "rails/test_help"

module ActiveSupport
  class TestCase
    parallelize(workers: :number_of_processors)

    private

    def build_hardware(attrs = {})
      Hardware.create!(
        { title: "Test Hardware", body: "Description", quantity: 10, quantity_unit: "units" }.merge(attrs)
      )
    end

    def build_bid(hardware, price)
      bid = hardware.bids.build(price: price)
      bid.build_contact_detail(name: "Test User", phone: "+44 7700 900000", address: "1 Test Street, London, E1 6RF")
      bid.save!
      bid
    end
  end
end
