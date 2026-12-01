CREATE OR REPLACE VIEW `hotel-booking-bi.hotel_analytics.stg_bookings` AS
SELECT
  hotel,
  is_canceled,
  lead_time,
  PARSE_DATE('%Y %B %d', FORMAT('%d %s %d', arrival_date_year, arrival_date_month, arrival_date_day_of_month)) AS arrival_date,
  stays_in_weekend_nights + stays_in_week_nights AS total_nights,
  adults,
  IFNULL(SAFE_CAST(children AS INT64), 0) AS children,
  babies,
  NULLIF(country, 'NULL') AS country,
  market_segment,
  distribution_channel,
  deposit_type,
  customer_type,
  is_repeated_guest,
  adr
FROM `hotel-booking-bi.hotel_analytics.raw_bookings`
WHERE adults + IFNULL(SAFE_CAST(children AS INT64), 0) + babies > 0
  AND adr >= 0;

SELECT
  COUNT(*) AS total_rows
FROM `hotel-booking-bi.hotel_analytics.stg_bookings`;