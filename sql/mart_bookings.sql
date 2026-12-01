CREATE OR REPLACE TABLE `hotel-booking-bi.hotel_analytics.mart_bookings` AS
SELECT
  *,
  DATE_TRUNC(arrival_date, MONTH) AS arrival_month,
  adults + children + babies AS total_guests,
  IF(is_canceled = 0, adr * total_nights, 0) AS est_revenue,
  CASE
    WHEN lead_time <= 7 THEN '1. 0-7 days'
    WHEN lead_time <= 30 THEN '2. 8-30 days'
    WHEN lead_time <= 90 THEN '3. 31-90 days'
    WHEN lead_time <= 180 THEN '4. 91-180 days'
    ELSE '5. 180+ days'
  END AS lead_time_bucket
FROM `hotel-booking-bi.hotel_analytics.stg_bookings`;