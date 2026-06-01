require "test_helper"

class ReportTest < ActiveSupport::TestCase
  test "valid report" do
    report = reports(:one)

    assert report.valid?
  end

  test "player name is required" do
    report = reports(:one)
    report.player_name = nil

    assert_not report.valid?
  end

  test "position is required" do
    report = reports(:one)
    report.position = nil

    assert_not report.valid?
  end

  test "grade cannot be below 1" do
    report = reports(:one)
    report.grade = 0

    assert_not report.valid?
  end

  test "grade cannot be above 100" do
    report = reports(:one)
    report.grade = 101

    assert_not report.valid?
  end

  test "soft delete marks report as deleted" do
    report = reports(:one)

    report.soft_delete

    assert report.deleted?
    assert_not_nil report.deleted_at
  end

  test "restore clears deleted status" do
    report = reports(:one)

    report.soft_delete
    report.restore

    assert_not report.deleted?
    assert_nil report.deleted_at
  end
end