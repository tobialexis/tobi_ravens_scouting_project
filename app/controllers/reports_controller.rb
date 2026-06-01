class ReportsController < ApplicationController
  before_action :set_report, only: %i[
    show
    edit
    update
    destroy
    restore
    permanent_delete
  ]

  def index
    active_reports = Report.where(deleted_at: nil)

    @reports =
      if params[:position].present?
        active_reports.where(position: params[:position])
      else
        active_reports.order(created_at: :desc)
      end
  end

  def deleted
    @reports = Report.where.not(deleted_at: nil).order(deleted_at: :desc)
  end

  def show
  end

  def new
    @report = Report.new
  end

  def edit
  end

  def create
    @report = Report.new(report_params)

    respond_to do |format|
      if @report.save
        format.html { redirect_to @report, notice: "Report was successfully created." }
        format.json { render :show, status: :created, location: @report }
      else
        format.html { render :new, status: :unprocessable_content }
        format.json { render json: @report.errors, status: :unprocessable_content }
      end
    end
  end

  def update
    respond_to do |format|
      if @report.update(report_params)
        format.html { redirect_to @report, notice: "Report was successfully updated.", status: :see_other }
        format.json { render :show, status: :ok, location: @report }
      else
        format.html { render :edit, status: :unprocessable_content }
        format.json { render json: @report.errors, status: :unprocessable_content }
      end
    end
  end

  def destroy
    @report.soft_delete

    respond_to do |format|
      format.html { redirect_to reports_path, notice: "Report was moved to deleted reports.", status: :see_other }
      format.json { head :no_content }
    end
  end

  def restore
    @report.restore

    redirect_to deleted_reports_path, notice: "Report was successfully restored."
    def permanent_delete
  @report.destroy!

  redirect_to deleted_reports_path, notice: "Report was permanently deleted."
end
  end

  def permanent_delete
    @report.destroy!

    redirect_to deleted_reports_path, notice: "Report was permanently deleted."
  end

  private

  def set_report
    @report = Report.find(params.expect(:id))
  end

  def report_params
    params.expect(
      report: [
        :player_name,
        :position,
        :college,
        :height,
        :age,
        :weight,
        :speed_40,
        :player_comparison,
        :draft_projection,
        :strengths,
        :weaknesses,
        :grade,
        :notes,
        :photo
      ]
    )
  end
end