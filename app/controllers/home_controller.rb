class HomeController < ApplicationController
  def index
    @recent_visits = CareVisit.includes(:client)
      .recent
      .limit(5)

    @total_clients = Client.count
    @total_visits = CareVisit.count
    @visits_today = CareVisit.today.count
  end
end
