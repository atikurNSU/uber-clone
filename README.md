# Uber Clone

Sign in with a name, set a pick-up and drop-off, compare fares and follow the driver on a simulated map.

![Preview](preview.webp)

## Features

- Bike, Car and XL fares worked out from the trip length
- A map you can tap to change the drop-off
- Driver on the way, trip progress, rating and cancelling
- Trip history with the total spent

## Run it

You need [Node.js](https://nodejs.org) 22.13 or newer. There are no packages to install.

```
git clone https://github.com/atikurNSU/uber-clone.git
cd uber-clone
npm start
```

Then open http://localhost:3001. The app starts with sample data. **Reset demo** at the bottom of the page brings it back.

If you open `index.html` without the server, the app still works but saves in the browser instead of the database.

## Database

The data is saved in a SQLite file, `data/app.db`, which is made the first time you start the app. It is not part of this repository.

- `rider`: the name, chosen places and ride type
- `trips`: every completed or cancelled trip, with fare and rating

The page sends its data to `/api/state` after each change, and the server saves it to these tables in one transaction. `meta` holds a version number, so an old tab cannot overwrite newer data. The app has one shared set of data and no user accounts, and the server only answers on your own computer.

## Files

- `index.html`, `uber.js`: the page, its screens and logic
- `kit.js`, `kit.css`: helpers and base styles
- `server.js`: the web server and API
- `schema.sql`, `db.js`: the tables, and the code that reads and writes them
- `test/`: tests, run with `npm test`

## About

Owner: [atikurNSU](https://github.com/atikurNSU)

The city, drivers and fares are made up, and there are no real payments. The sign-in only asks for a name, so it is not account security.

The original project used Java, MySQL and the Google Maps API. That original code is not in this repository.
