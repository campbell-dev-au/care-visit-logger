class CareVisitsController < ApplicationController
  before_action :set_client
  before_action :set_care_visit, only: [ :show, :edit, :update, :destroy ]
  rescue_from ActiveRecord::RecordNotFound, with: :not_found

  # GET /clients/:client_id/care_visits
  def index
    @care_visits = @client.care_visits.recent
  end

  # GET /client/:client_id/care_visits/:id
  def show
    # @client and @care_visit are set by before_actions
  end

  # GET /clients/:client_id/care_visits/new
  def new
    @care_visit = @client.care_visits.build
    # Set defaults
    @care_visit.visit_date = Date.today
    @care_visit.arrival_time = Time.current
  end

  # POST /clients/:client_id/care_visits
  def create
    @care_visit = @client.care_visits.build(care_visit_params)

    if @care_visit.save
      redirect_to client_care_visit_path(@client, @care_visit),
        notice: "Care visit was successfully recorded."
    else
      render :new, status: :unprocessable_entity
    end
  end

  # GET /clients/:client_id/care_visits/:id/edit
  def edit
    # @client and @care_visit are set by before_actions
  end

  # PATCH/PUT /clients/:client_id/care_visits/:id
  def update
    if @care_visit.update(care_visit_params)
      redirect_to client_care_visit_path(@client, @care_visit),
        notice: "Care visit was successfully updated."
    else
      render :edit, status: :unprocessable_entity
    end
  end

  # DELETE /clients/:client_id/care_visits/:id
  def destroy
    @care_visit.destroy
    redirect_to client_care_visits_path(@client),
      notice: "Care visit was successfully deleted."
  end

  private

  def set_client
    @client = Client.find(params[:client_id])
  end

  def set_care_visit
    @care_visit = @client.care_visits.find(params[:id])
  end

  def care_visit_params
    params.require(:care_visit).permit(
      :visit_date,
      :arrival_time,
      :departure_time,
      :visit_type,
      :tasks_completed,
      :notes
    )
  end

  def not_found
    render file: Rails.public_path.join("404.html"),
      status: :not_found,
      layout: false
  end
end
