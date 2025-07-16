class ErrorReportsController < ApplicationController
  def index
    @error_reports = ErrorReport.all.order(created_at: :desc)
  end

  def show
    @error_report = ErrorReport.find(params[:id])
  end

  def new
    @error_report = ErrorReport.new
  end

  def create
    @error_report = Errorreport.new(error_report_params)
    if @error_report.save
      if @error_report[:error_report][:screenshot].present?
        @error_report.screenshot.attach(params[:error_report][:screenshot])
      end
      redirect_to @error_report, notice: "Error report submitted successfully!"
    else
      render :new, status: :unprocessable_entity
    end
  end

  private
  def error_report_params
    params.require(:error_report).permit(:project, :error_code, :title, :solution, :submittted_by)
  end
end
