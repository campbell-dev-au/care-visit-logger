class ClientsController < ApplicationController
  before_action :set_client, only: [ :show, :edit, :update, :destroy ]
  rescue_from ActiveRecord::RecordNotFound, with: :not_found

  # GET /clients
  def index
    @clients = Client.order(:last_name, :first_name)
  end

  # GET /clients/:id
  def show
    # @client is set by before_action
    @care_visits = @client.care_visits.recent.limit(10)
  end

  # GET /clients/new
  def new
    @client = Client.new
  end

  # POST /clients
  def create
    @client = Client.new(client_params)

    if @client.save
      redirect_to @client, notice: "Client was successfully created."
    else
      render :new, status: :unprocessable_entity
    end
  end

  # GET /clients:id/edit
  def edit
    # @client is set by before_action
  end

  # PATCH/PUT /clients:id
  def update
    if @client.update(client_params)
      redirect_to @client, notice: "Client was successfully updated."
    else
      render :edit, status: :unprocessable_entity
    end
  end

  # DELETE /clients/:id
  def destroy
    @client.destroy
    redirect_to clients_path, notice: "Client was successfully deleted."
  end

  private

  # Callback to find client for show/edit/update/destroy
  def set_client
    @client = Client.find(params[:id])
  end

  # Strong parameters - whitelist allowed attributes
  def client_params
    params.require(:client).permit(
      :first_name,
      :last_name,
      :date_of_birth,
      :phone,
      :address,
      :care_notes
    )
  end

  def not_found
    render file: Rails.public_path.join("404.html"),
      status: :not_found,
      layout: false
  end
end
