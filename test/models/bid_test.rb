require "test_helper"

class BidTest < ActiveSupport::TestCase
  setup do
    @hardware = build_hardware
  end

  test "creating a bid sets hardware lowest_bid when no bids existed" do
    build_bid(@hardware, 80)

    assert_equal 80, @hardware.reload.lowest_bid
  end

  test "creating a lower bid updates hardware lowest_bid" do
    build_bid(@hardware, 100)
    build_bid(@hardware, 60)

    assert_equal 60, @hardware.reload.lowest_bid
  end

  test "creating a higher bid does not change hardware lowest_bid" do
    build_bid(@hardware, 50)
    build_bid(@hardware, 200)

    assert_equal 50, @hardware.reload.lowest_bid
  end

  test "creating a bid equal to the current lowest does not change lowest_bid" do
    build_bid(@hardware, 50)
    build_bid(@hardware, 50)

    assert_equal 50, @hardware.reload.lowest_bid
  end

  test "lowest_bid reflects the minimum across many bids" do
    [300, 150, 25, 400, 99].each { |p| build_bid(@hardware, p) }

    assert_equal 25, @hardware.reload.lowest_bid
  end

  test "bid is invalid without a price" do
    bid = @hardware.bids.build
    bid.build_contact_detail(name: "Test", phone: "+44 7700 900000", address: "1 Test Street, London, E1 6RF")

    assert_not bid.valid?
    assert_includes bid.errors[:price], "can't be blank"
  end

  test "bid is invalid with a zero price" do
    bid = @hardware.bids.build(price: 0)
    bid.build_contact_detail(name: "Test", phone: "+44 7700 900000", address: "1 Test Street, London, E1 6RF")

    assert_not bid.valid?
    assert_includes bid.errors[:price], "must be greater than 0"
  end

  test "bid is invalid with a negative price" do
    bid = @hardware.bids.build(price: -10)
    bid.build_contact_detail(name: "Test", phone: "+44 7700 900000", address: "1 Test Street, London, E1 6RF")

    assert_not bid.valid?
    assert_includes bid.errors[:price], "must be greater than 0"
  end

  test "bid is invalid without contact detail" do
    bid = @hardware.bids.build(price: 50)

    assert_not bid.valid?
    assert_includes bid.errors[:contact_detail], "can't be blank"
  end
end
