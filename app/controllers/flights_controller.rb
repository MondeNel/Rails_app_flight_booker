class FlightsController < ApplicationController
  def index
    @airport_options = Airport.all.map { |a| [ a.code, a.id ] }
    @date_options = Flight.available_dates
    @flights = Flight.search(params) if params[:commit]
  end
end
