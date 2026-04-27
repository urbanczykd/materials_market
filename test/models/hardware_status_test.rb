require "test_helper"

class HardwareStatusTest < ActiveSupport::TestCase
  test "hardware defaults to open status" do
    hardware = build_hardware
    assert hardware.open?
    assert_not hardware.closed?
  end

  test "hardware can be closed" do
    hardware = build_hardware
    hardware.closed!
    assert hardware.closed?
    assert_not hardware.open?
  end

  test "Hardware.open scope returns only open hardwares" do
    open_hardware = build_hardware(title: "Open One")
    closed_hardware = build_hardware(title: "Closed One")
    closed_hardware.closed!

    results = Hardware.open
    assert_includes results, open_hardware
    assert_not_includes results, closed_hardware
  end

  test "Hardware.open scope excludes all closed hardwares" do
    build_hardware(title: "First").closed!
    build_hardware(title: "Second").closed!

    assert_empty Hardware.open
  end
end
