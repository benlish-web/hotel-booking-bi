CREATE OR REPLACE TABLE `hotel-booking-bi.hotel_analytics.agg_lead_time` AS
SELECT
  hotel,
  lead_time_bucket,
  deposit_type,
  COUNT(*) AS bookings,
  SUM(is_canceled) AS canceled,
  ROUND(AVG(is_canceled) * 100, 1) AS cancel_rate_pct
FROM `hotel-booking-bi.hotel_analytics.mart_bookings`
GROUP BY hotel, lead_time_bucket, deposit_type;