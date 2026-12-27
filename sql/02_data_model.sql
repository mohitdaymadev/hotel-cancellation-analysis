-- Rows with no guests or a negative nightly rate are removed.
DROP TABLE IF EXISTS fact_bookings;
CREATE TABLE fact_bookings AS
WITH b AS (
  SELECT *, CASE arrival_date_month WHEN 'January' THEN 1 WHEN 'February' THEN 2 WHEN 'March' THEN 3 WHEN 'April' THEN 4
    WHEN 'May' THEN 5 WHEN 'June' THEN 6 WHEN 'July' THEN 7 WHEN 'August' THEN 8 WHEN 'September' THEN 9
    WHEN 'October' THEN 10 WHEN 'November' THEN 11 ELSE 12 END AS m,
    CAST(lead_time AS INTEGER) AS lead_days,
    CAST(stays_in_weekend_nights AS INTEGER)+CAST(stays_in_week_nights AS INTEGER) AS nights
  FROM bookings
  WHERE CAST(adults AS INTEGER)+CAST(children AS INTEGER)+CAST(babies AS INTEGER) > 0 AND CAST(adr AS REAL) >= 0)
SELECT ROW_NUMBER() OVER () AS booking_id, hotel,
  printf('%s-%02d-%02d', arrival_date_year, m, CAST(arrival_date_day_of_month AS INTEGER)) AS arrival_date,
  printf('%02d', m) AS arrival_month, lead_days, nights, CAST(adr AS REAL) AS nightly_rate,
  ROUND(CAST(adr AS REAL)*nights,2) AS booking_value, CAST(is_canceled AS INTEGER) AS is_canceled,
  CASE WHEN lead_days <= 7 THEN '1. 0-7 days' WHEN lead_days <= 30 THEN '2. 8-30 days' WHEN lead_days <= 90 THEN '3. 31-90 days'
       WHEN lead_days <= 180 THEN '4. 91-180 days' ELSE '5. 181+ days' END AS lead_band,
  market_segment, deposit_type, customer_type,
  CASE WHEN country='PRT' THEN 'Portugal' ELSE 'International' END AS guest_origin,
  CASE is_repeated_guest WHEN '1' THEN 'Repeat guest' ELSE 'New guest' END AS guest_type,
  CASE WHEN previous_cancellations='0' THEN 'None' ELSE '1 or more' END AS prior_cancellations,
  CASE WHEN total_of_special_requests='0' THEN '0' WHEN total_of_special_requests='1' THEN '1' ELSE '2+' END AS special_requests,
  CASE WHEN nights <= 2 THEN '1. 0-2 nights' WHEN nights <= 4 THEN '2. 3-4 nights' WHEN nights <= 7 THEN '3. 5-7 nights' ELSE '4. 8+ nights' END AS stay_band
FROM b;

DROP TABLE IF EXISTS dim_date;
CREATE TABLE dim_date AS
WITH RECURSIVE d(date) AS (SELECT date((SELECT MIN(arrival_date) FROM fact_bookings),'start of year')
  UNION ALL SELECT date(date,'+1 day') FROM d WHERE date < '2017-12-31')
SELECT date, strftime('%Y',date) AS year, strftime('%Y-%m',date) AS year_month FROM d;
