# This file should ensure the existence of records required to run the application in every environment (production,
# development, test). The code here should be idempotent so that it can be executed at any point in every environment.
# The data can then be loaded with the bin/rails db:seed command (or created alongside the database with db:setup).
#
# Example:
#
#   ["Action", "Comedy", "Drama", "Horror"].each do |genre_name|
#     MovieGenre.find_or_create_by!(name: genre_name)
#   end
puts "Clearing old data..."
Booking.destroy_all
Flight.destroy_all
Airport.destroy_all

puts "Creating South African airports..."
cpt = Airport.create!(code: "CPT") # Cape Town International
jnb = Airport.create!(code: "JNB") # O.R. Tambo International (Johannesburg)
dur = Airport.create!(code: "DUR") # King Shaka International (Durban)
plz = Airport.create!(code: "PLZ") # Chief Dawid Stuurman International (Gqeberha)
bfn = Airport.create!(code: "BFN") # Bram Fischer International (Bloemfontein)

airports = [ cpt, jnb, dur, plz, bfn ]

puts "Creating flights for the next 5 days..."
# Simple nested loops that are easy to read and debug
5.times do |day_index|
  flight_date = Date.today + day_index.days

  airports.each do |departure|
    airports.each do |arrival|
      # Skip creating a flight from an airport to itself
      next if departure == arrival

      # Create a morning flight (08:00) and an afternoon flight (15:30)
      Flight.create!(
        departure_airport: departure,
        arrival_airport: arrival,
        start_datetime: flight_date.to_datetime + 8.hours,
        duration: 120 # 2 hours in minutes
      )

      Flight.create!(
        departure_airport: departure,
        arrival_airport: arrival,
        start_datetime: flight_date.to_datetime + 15.hours + 30.minutes,
        duration: 135
      )
    end
  end
end

puts "Done! Created #{Airport.count} airports and #{Flight.count} flights."
