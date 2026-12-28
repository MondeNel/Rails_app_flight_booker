# Odin Flight Booker

A one-way airline flight booking application built with Ruby on Rails and Tailwind CSS as part of [The Odin Project's Ruby on Rails Curriculum](https://theodinproject.com).

This project focuses on advanced form handling, prepopulated dropdowns, radio button selections, database seeding, and nested form submissions (`accepts_nested_attributes_for` and `fields_for`).

## Features

- **Flight Search:** Search available one-way flights across major South African hubs (`CPT`, `JNB`, `DUR`, `PLZ`, `BFN`) by departure airport, arrival airport, flight date, and passenger count (1–4).
- **Flight Selection:** View matching flights with departure times and flight durations, and select a flight via radio buttons.
- **Multi-Passenger Booking:** Dynamically renders passenger detail sub-forms based on the selected ticket count and creates the `Booking` and associated `Passenger` records in a single submission.
- **Booking Confirmation:** Displays a boarding-pass-style itinerary and passenger manifest upon successful booking.

## Tech Stack

- **Ruby on Rails 8**
- **SQLite3**
- **Tailwind CSS** (`tailwindcss-rails`)

## Data Architecture

- **`Airport`**: Stores airport codes and defines `departing_flights` and `arriving_flights` associations.
- **`Flight`**: Links `departure_airport` and `arrival_airport` to the `airports` table, and provides search and date-formatting helpers.
- **`Booking`**: Connects a `Flight` to multiple `Passengers` using `accepts_nested_attributes_for :passengers`.
- **`Passenger`**: Stores passenger `name` and `email` linked to a `Booking`.

## Local Setup

1. **Clone the repository:**
   ```bash
   git clone https://github.com
   cd Rails_app_flight_booker
   ```

2. **Install dependencies:**
   ```bash
   bundle install
   ```

3. **Set up and seed the database:**
   ```bash
   rails db:migrate
   rails db:seed:replant
   ```

4. **Start the development server (with Tailwind CSS watcher):**
   ```bash
   bin/dev
   ```
   Visit `http://localhost:3000` in your browser to search and book flights.
