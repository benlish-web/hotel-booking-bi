SELECT
  (SELECT COUNT(*) FROM `hotel-booking-bi.hotel_analytics.mart_bookings`) AS rows_mart,
  (SELECT SUM(bookings) FROM `hotel-booking-bi.hotel_analytics.agg_monthly`) AS rows_monthly,
  (SELECT SUM(bookings) FROM `hotel-booking-bi.hotel_analytics.agg_segment`) AS rows_segment,
  (SELECT SUM(bookings) FROM `hotel-booking-bi.hotel_analytics.agg_lead_time`) AS rows_lead_time;