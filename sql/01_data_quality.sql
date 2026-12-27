SELECT COUNT(*) AS bookings, SUM(CAST(is_canceled AS INTEGER)) AS cancelled FROM bookings;
SELECT SUM(children='NA') AS missing_children, SUM(country='NULL') AS missing_country,
  SUM(CAST(adr AS REAL) < 0) AS negative_rate FROM bookings;
SELECT COUNT(*) AS bookings_with_no_guests FROM bookings
WHERE CAST(adults AS INTEGER)+CAST(children AS INTEGER)+CAST(babies AS INTEGER) = 0;
