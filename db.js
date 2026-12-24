/* Moves the app's data between the page and the tables in schema.sql. */
module.exports = {
  port: 3001,
  page: 'uber.js',
  tables: ['trips', 'rider'],   // emptied in this order before each save
  load(all) {
    const [r] = all('SELECT * FROM rider');
    return {
      user: r.name, from: r.pickup, to: r.dropoff, kind: r.ride_type,
      trips: all('SELECT * FROM trips ORDER BY rowid').map(t => ({ id: t.id, from: t.pickup, to: t.dropoff, kind: t.ride_type, fare: t.fare, r: t.rating, date: t.day, state: t.status }))
    };
  },
  store(add, s) {
    add('rider', { id: 1, name: s.user, pickup: s.from, dropoff: s.to, ride_type: s.kind });
    s.trips.forEach(t => add('trips', { id: t.id, pickup: t.from, dropoff: t.to, ride_type: t.kind, fare: t.fare, rating: t.r, day: t.date, status: t.state }));
  }
};
