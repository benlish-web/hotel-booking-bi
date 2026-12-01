# Hotel Booking Demand Analysis (SQL + Tableau)

An end-to-end business intelligence project, raw hotel booking data is cleaned and modeled in Google BigQuery with SQL, then turned into a Tableau Public dashboard that explains demand seasonality, cancellation drivers, and which customer segments bring the most revenue.

Live dashboard: [Tableau Public](https://public.tableau.com/views/HotelBookingBI/Dashboard)

![Hotel Booking BI dashboard](Dashboard.png)

## Business questions and answers
1. How do bookings and revenue move over time?
   - Strongly seasonal and growing. Jan–Aug 2017 estimated revenue was up 26.4% (City Hotel) and 19.1% (Resort Hotel) versus the same months in 2016. August is the peak revenue month; January has the fewest bookings.
2. Which market segments cancel most?
   - Groups cancel 61.1% of bookings (68.9% at the City Hotel), against an overall rate of 37.1%. Direct (15.4%) and Corporate (18.8%) cancel least.
3. Does booking further ahead mean more cancellations?
   - Yes. The cancellation rate rises from 9.6% for bookings made 0–7 days ahead to 57.0% for bookings made more than 180 days ahead.
4. Which segment is most valuable?
   - Online TA brings 52.7% of estimated revenue from 47.3% of bookings. Direct brings 15.8% of revenue from only 10.6% of bookings, at the same average daily rate (~114). Groups are 16.6% of bookings but only 7.2% of revenue.
5. Where do guests come from?
   - The top 10 countries make up 84.4% of bookings. Portugal alone is 40.7%, with a 56.7% cancellation rate, far above the UK (20.2%) and France (18.6%).

## Recommendations
1. Require a deposit or a confirmation deadline for group bookings.
2. Send a re-confirmation reminder for bookings made more than 90 days ahead.
3. Grow direct bookings (e.g. a member program): they earn the same rate as online travel agents with far fewer cancellations.
4. Investigate Portuguese bookings by segment and deposit type before setting any country-specific policy.

## Data
- Source: Hotel Booking Demand dataset, Antonio, de Almeida & Nunes (2019), Data in Brief 22, accessed via [TidyTuesday](https://github.com/rfordatascience/tidytuesday/tree/main/data/2020/2020-02-11).
- License: CC BY 4.0
- Size: 119,390 bookings (one city hotel and one resort hotel in Portugal), one row per booking.
- Period: arrivals from July 2015 to August 2017.

## Data pipeline
```
raw_bookings  →  stg_bookings (view)  →  mart_bookings  →  agg_* tables  →  Google Sheets  →  Tableau Public
```

## File Explanation
- sql/01_profiling.sql -> Checks row count, empty values, negative prices, bookings without guests
- sql/02_stg_bookings.sql -> Cleans the data and builds a real arrival date
- sql/03_mart_bookings.sql -> Adds arrival month, total guests, estimated revenue, lead-time buckets
- sql/04_agg_monthly.sql -> Monthly trend with month-over-month growth and running revenue (CTE + window functions)
- sql/05_agg_segment.sql -> Cancellation rate, ADR and revenue share per market segment
- sql/06_agg_lead_time.sql -> Cancellation rate per lead-time bucket and deposit type
- sql/07_agg_country.sql -> Top 10 countries by bookings (CTE + RANK)
- sql/08_checks.sql -> Validation (every summary table must add up to the same number of bookings)

## Cleaning decisions
- `children` values written as `NA` were treated as 0.
- `country` values written as the text `NULL` were converted to real NULLs and left out of the country analysis.
- 181 rows were removed: bookings with zero guests and bookings with a negative price. That leaves 119,209 rows (99.8% of the data).
- Exact duplicate rows were kept, because the dataset has no booking ID and two identical rows can be two real bookings.

## Limitations
- Revenue is an estimate: ADR × nights for non-canceled bookings only, in the dataset's original currency. No taxes, fees or commissions.
- 2015 starts in July, so year-over-year comparisons use January–August only.
- Bookings with a *Non Refund* deposit show a 99.4% cancellation rate. That is unexpected and likely reflects how the field was recorded, so it is reported as an open question, not as a cause.
- There is no commission or cost data, so the case for direct bookings is a hypothesis to test.

## Tools
Google BigQuery (SQL: CTEs, window functions, views), Google Sheets, Tableau Public, GitHub.
