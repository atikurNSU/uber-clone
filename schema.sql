-- Tables for Uber Clone. server.js runs this file when it starts.
CREATE TABLE IF NOT EXISTS rider (
  id        INTEGER PRIMARY KEY CHECK (id = 1),
  name      TEXT NOT NULL,              -- empty when signed out
  pickup    TEXT NOT NULL,
  dropoff   TEXT NOT NULL,
  ride_type TEXT NOT NULL CHECK (ride_type IN ('Bike', 'Car', 'XL')),
  CHECK (pickup <> dropoff)
);
CREATE TABLE IF NOT EXISTS trips (
  id        TEXT PRIMARY KEY,
  pickup    TEXT NOT NULL,
  dropoff   TEXT NOT NULL,
  ride_type TEXT NOT NULL CHECK (ride_type IN ('Bike', 'Car', 'XL')),
  fare      REAL NOT NULL CHECK (fare >= 0),
  rating    INTEGER CHECK (rating BETWEEN 1 AND 5),
  day       TEXT NOT NULL,
  status    TEXT NOT NULL CHECK (status IN ('Completed', 'Cancelled'))
);
