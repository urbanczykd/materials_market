require "test_helper"

class HardwareTest < ActiveSupport::TestCase
  setup do
    @hardware = build_hardware
  end

  test "recalculate_lowest_bid! sets lowest_bid to the minimum bid price" do
    build_bid(@hardware, 100)
    build_bid(@hardware, 50)
    build_bid(@hardware, 75)

    @hardware.recalculate_lowest_bid!

    assert_equal 50, @hardware.lowest_bid
  end

  test "recalculate_lowest_bid! sets lowest_bid to nil when there are no bids" do
    @hardware.update_column(:lowest_bid, 99)

    @hardware.recalculate_lowest_bid!

    assert_nil @hardware.lowest_bid
  end

  test "recalculate_lowest_bid! sets lowest_bid to the only bid when there is one" do
    build_bid(@hardware, 42)

    @hardware.recalculate_lowest_bid!

    assert_equal 42, @hardware.lowest_bid
  end

  test "recalculate_lowest_bid! persists the value to the database" do
    build_bid(@hardware, 30)

    @hardware.recalculate_lowest_bid!

    assert_equal 30, @hardware.reload.lowest_bid
  end
end
