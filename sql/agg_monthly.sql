CREATE OR REPLACE TABLE `hotel-booking-bi.hotel_analytics.agg_monthly` AS
WITH monthly AS (
  SELECT
    arrival_month,
    hotel,
    COUNT(*) AS bookings,
    SUM(is_canceled) AS canceled,
    SUM(est_revenue) AS est_revenue
  FROM `hotel-booking-bi.hotel_analytics.mart_bookings`
  GROUP BY arrival_month, hotel
)
SELECT
  *,
  ROUND(SAFE_DIVIDE(canceled, bookings) * 100, 1) AS cancel_rate_pct,
  LAG(est_revenue) OVER w AS prev_month_revenue,
  ROUND(SAFE_DIVIDE(est_revenue - LAG(est_revenue) OVER w, LAG(est_revenue) OVER w) * 100, 1) AS mom_growth_pct,
  SUM(est_revenue) OVER w AS running_revenue
FROM monthly
-- satu definisi jendela, dipakai tiga kali di atas
WINDOW w AS (PARTITION BY hotel ORDER BY arrival_month);