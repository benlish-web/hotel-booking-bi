SELECT
  COUNT(*) AS total_rows,
  COUNTIF(children IS NULL) AS no_children,
  COUNTIF(country = 'NULL' OR country IS NULL) AS no_country,
  COUNTIF(adr < 0) AS negative_adr,
  MIN(adr) AS min_adr,
  MAX(adr) AS max_adr,
  COUNTIF(adults + IFNULL(children, 0) + babies = 0) AS no_guest,
  COUNTIF(stays_in_weekend_nights + stays_in_week_nights = 0) AS zero_night,
  MIN(arrival_date_year) AS from_year,
  MAX(arrival_date_year) AS to_year
FROM `hotel-booking-bi.hotel_analytics.raw_bookings`;