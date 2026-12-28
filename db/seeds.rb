# This file should ensure the existence of records required to run the application in every environment (production,
# development, test). The code here should be idempotent so that it can be executed at any point in every environment.
# The data can then be loaded with the bin/rails db:seed command (or created alongside the database with db:setup).
#
# Example:
#
#   ["Action", "Comedy", "Drama", "Horror"].each do |genre_name|
#     MovieGenre.find_or_create_by!(name: genre_name)
#   end
codes = %w[SFO NYC LAX ORD ATL DFW]
airports = codes.map { |code| Airport.create!(code: code) }

5.times do |day_offset|
  date = Date.today + day_offset.days
  airports.permutation(2).each do |dep, arr|
    2.times do
      Flight.create!(
        departure_airport: dep,
        arrival_airport: arr,
        start_datetime: date.to_datetime + rand(6..20).hours + [ 0, 15, 30, 45 ].sample.minutes,
        duration: rand(60..360)
      )
    end
  end
end
