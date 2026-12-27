-- name: kpi
SELECT COUNT(is_canceled) AS total, SUM(is_canceled) AS events, ROUND(100.0*AVG(is_canceled),2) AS rate_pct FROM fact_bookings;

-- name: lead
-- Booking lead time
SELECT lead_band AS label, COUNT(is_canceled) AS total, SUM(is_canceled) AS events,
  ROUND(100.0*AVG(is_canceled),1) AS rate_pct
FROM fact_bookings 
GROUP BY 1 HAVING COUNT(is_canceled) > 0 ORDER BY 1;

-- name: segment
-- Market segment
SELECT market_segment AS label, COUNT(is_canceled) AS total, SUM(is_canceled) AS events,
  ROUND(100.0*AVG(is_canceled),1) AS rate_pct
FROM fact_bookings 
GROUP BY 1 HAVING COUNT(is_canceled) > 0 ORDER BY 1;

-- name: deposit
-- Deposit type
SELECT deposit_type AS label, COUNT(is_canceled) AS total, SUM(is_canceled) AS events,
  ROUND(100.0*AVG(is_canceled),1) AS rate_pct
FROM fact_bookings 
GROUP BY 1 HAVING COUNT(is_canceled) > 0 ORDER BY 1;

-- name: prior
-- Previous cancellations
SELECT prior_cancellations AS label, COUNT(is_canceled) AS total, SUM(is_canceled) AS events,
  ROUND(100.0*AVG(is_canceled),1) AS rate_pct
FROM fact_bookings 
GROUP BY 1 HAVING COUNT(is_canceled) > 0 ORDER BY 1;

-- name: requests
-- Special requests
SELECT special_requests AS label, COUNT(is_canceled) AS total, SUM(is_canceled) AS events,
  ROUND(100.0*AVG(is_canceled),1) AS rate_pct
FROM fact_bookings 
GROUP BY 1 HAVING COUNT(is_canceled) > 0 ORDER BY 1;

-- name: hotel
-- Hotel type
SELECT hotel AS label, COUNT(is_canceled) AS total, SUM(is_canceled) AS events,
  ROUND(100.0*AVG(is_canceled),1) AS rate_pct
FROM fact_bookings 
GROUP BY 1 HAVING COUNT(is_canceled) > 0 ORDER BY 1;

-- name: customer
-- Customer type
SELECT customer_type AS label, COUNT(is_canceled) AS total, SUM(is_canceled) AS events,
  ROUND(100.0*AVG(is_canceled),1) AS rate_pct
FROM fact_bookings 
GROUP BY 1 HAVING COUNT(is_canceled) > 0 ORDER BY 1;

-- name: origin
-- Guest origin
SELECT guest_origin AS label, COUNT(is_canceled) AS total, SUM(is_canceled) AS events,
  ROUND(100.0*AVG(is_canceled),1) AS rate_pct
FROM fact_bookings 
GROUP BY 1 HAVING COUNT(is_canceled) > 0 ORDER BY 1;

-- name: guest
-- New or repeat guest
SELECT guest_type AS label, COUNT(is_canceled) AS total, SUM(is_canceled) AS events,
  ROUND(100.0*AVG(is_canceled),1) AS rate_pct
FROM fact_bookings 
GROUP BY 1 HAVING COUNT(is_canceled) > 0 ORDER BY 1;

-- name: month
-- Arrival month
SELECT arrival_month AS label, COUNT(is_canceled) AS total, SUM(is_canceled) AS events,
  ROUND(100.0*AVG(is_canceled),1) AS rate_pct
FROM fact_bookings 
GROUP BY 1 HAVING COUNT(is_canceled) > 0 ORDER BY 1;

-- name: stay
-- Length of stay
SELECT stay_band AS label, COUNT(is_canceled) AS total, SUM(is_canceled) AS events,
  ROUND(100.0*AVG(is_canceled),1) AS rate_pct
FROM fact_bookings 
GROUP BY 1 HAVING COUNT(is_canceled) > 0 ORDER BY 1;

-- name: year
-- Arrival year
SELECT substr(arrival_date,1,4) AS label, COUNT(is_canceled) AS total, SUM(is_canceled) AS events,
  ROUND(100.0*AVG(is_canceled),1) AS rate_pct
FROM fact_bookings 
GROUP BY 1 HAVING COUNT(is_canceled) > 0 ORDER BY 1;

-- name: monthly
WITH m AS (SELECT substr(arrival_date,1,7) AS month, COUNT(*) AS bookings, SUM(is_canceled) AS cancelled,
  SUM(booking_value*is_canceled) AS lost_value FROM fact_bookings GROUP BY 1)
SELECT month, bookings, cancelled, ROUND(100.0*cancelled/bookings,1) AS rate_pct, ROUND(lost_value,0) AS lost_value,
  ROUND(SUM(lost_value) OVER (ORDER BY month),0) AS running_lost_value FROM m ORDER BY month;

-- name: value
SELECT ROUND(SUM(booking_value),0) AS booked_value, ROUND(SUM(booking_value*is_canceled),0) AS cancelled_value,
  ROUND(AVG(CASE WHEN is_canceled=1 THEN booking_value END),0) AS avg_cancelled_value FROM fact_bookings;

-- name: risk_combo
SELECT lead_band, deposit_type, COUNT(is_canceled) AS total, SUM(is_canceled) AS events, ROUND(100.0*AVG(is_canceled),1) AS rate_pct FROM fact_bookings  GROUP BY 1,2 ORDER BY 1,2;
