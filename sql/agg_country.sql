CREATE OR REPLACE TABLE `hotel-booking-bi.hotel_analytics.agg_country` AS
WITH per_country AS (
  SELECT
    country,
    COUNT(*) AS bookings,
    SUM(is_canceled) AS canceled,
    ROUND(AVG(is_canceled) * 100, 1) AS cancel_rate_pct,
    ROUND(AVG(IF(is_canceled = 0, adr, NULL)), 2) AS avg_adr_stayed
  FROM `hotel-booking-bi.hotel_analytics.mart_bookings`
  WHERE country IS NOT NULL
  GROUP BY country
),
ranked AS (
  SELECT
    *,
    RANK() OVER (ORDER BY bookings DESC) AS rank_bookings
  FROM per_country
)
SELECT *
FROM ranked
WHERE rank_bookings <= 10;