class Flight < ApplicationRecord
  belongs_to :departure_airport, class_name: "Airport"
  belongs_to :arrival_airport, class_name: "Airport"
  has_many :bookings, dependent: :destroy
  has_many :passengers, through: :bookings

  def self.available_dates
    pluck(:start_datetime).map { |d| [ d.strftime("%d/%m/%Y"), d.to_date ] }.uniq
  end

  def self.search(params)
    return none if params[:departure_airport_id].blank?

    where(
      departure_airport_id: params[:departure_airport_id],
      arrival_airport_id: params[:arrival_airport_id],
      start_datetime: params[:date].to_date.all_day
    )
  end

  def formatted_date
    start_datetime.strftime("%d %b %Y at %H:%M")
  end
end
