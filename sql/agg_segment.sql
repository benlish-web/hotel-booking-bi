CREATE OR REPLACE TABLE `hotel-booking-bi.hotel_analytics.agg_segment` AS
SELECT
  hotel,
  market_segment,
  COUNT(*) AS bookings,
  SUM(is_canceled) AS canceled,
  ROUND(AVG(is_canceled) * 100, 1) AS cancel_rate_pct,
  ROUND(AVG(IF(is_canceled = 0, adr, NULL)), 2) AS avg_adr_stayed,
  ROUND(AVG(total_nights), 2) AS avg_nights,
  ROUND(SUM(est_revenue), 0) AS est_revenue,
  ROUND(SUM(est_revenue) / SUM(SUM(est_revenue)) OVER (PARTITION BY hotel) * 100, 1) AS revenue_share_pct
FROM `hotel-booking-bi.hotel_analytics.mart_bookings`
GROUP BY hotel, market_segment;