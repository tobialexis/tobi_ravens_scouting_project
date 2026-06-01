require "test_helper"

class ReportsControllerTest < ActionDispatch::IntegrationTest
  setup do
    @report = reports(:one)
  end

  test "should get index" do
    get reports_url
    assert_response :success
  end

  test "should get new" do
    get new_report_url
    assert_response :success
  end

  test "should create report" do
    assert_difference("Report.count") do
      post reports_url, params: {
        report: {
          college: @report.college,
          draft_projection: @report.draft_projection,
          grade: @report.grade,
          height: @report.height,
          notes: @report.notes,
          player_comparison: @report.player_comparison,
          player_name: "New Test Player",
          position: @report.position,
          speed_40: @report.speed_40,
          strengths: @report.strengths,
          weaknesses: @report.weaknesses,
          weight: @report.weight
        }
      }
    end

    assert_redirected_to report_url(Report.last)
  end

  test "should show report" do
    get report_url(@report)
    assert_response :success
  end

  test "should get edit" do
    get edit_report_url(@report)
    assert_response :success
  end

  test "should update report" do
    patch report_url(@report), params: {
      report: {
        college: @report.college,
        draft_projection: @report.draft_projection,
        grade: @report.grade,
        height: @report.height,
        notes: @report.notes,
        player_comparison: @report.player_comparison,
        player_name: "Updated Test Player",
        position: @report.position,
        speed_40: @report.speed_40,
        strengths: @report.strengths,
        weaknesses: @report.weaknesses,
        weight: @report.weight
      }
    }

    assert_redirected_to report_url(@report)
    assert_equal "Updated Test Player", @report.reload.player_name
  end

  test "should soft delete report" do
    assert_no_difference("Report.count") do
      delete report_url(@report)
    end

    assert_not_nil @report.reload.deleted_at
    assert_redirected_to reports_url
  end

  test "should restore deleted report" do
    @report.soft_delete

    patch restore_report_url(@report)

    assert_nil @report.reload.deleted_at
    assert_redirected_to deleted_reports_url
  end

  test "should permanently delete report" do
    @report.soft_delete

    assert_difference("Report.count", -1) do
      delete permanent_delete_report_url(@report)
    end

    assert_redirected_to deleted_reports_url
  end
end