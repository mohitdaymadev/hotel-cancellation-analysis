# Power BI report build guide

1. Get data > Text/CSV and load every file in `data/`. Apply `theme.json` (View > Themes > Browse).
2. Create the relationships below (one to many, single direction).
   - `dim_date` to `fact_bookings` on arrival_date
3. Create each measure in `measures.dax`. Format % measures as percentages.
4. Build four pages to match `../images/dashboard_1.png` to `dashboard_4.png`.

## Page 1: Cancellation Overview

Cards: Bookings, Cancellations, Cancellation rate, Booked value cancelled

| Visual | Type | Field |
|---|---|---|
| Cancellation rate by arrival month | Clustered column | arrival_date (month) |
| Cancelled value by month | Line | arrival_date (month) |
| Rate by hotel | Clustered column | hotel |
| Bookings by hotel | Donut | hotel |

## Page 2: Booking Window and Terms

Cards: 181+ days ahead, 0-7 days ahead, Non-refundable, No deposit

| Visual | Type | Field |
|---|---|---|
| Rate by lead time | Clustered column | lead_band |
| Bookings by lead time | Clustered column | lead_band |
| Rate by deposit type | Clustered bar | deposit_type |
| Lead time x deposit (rate %) | Matrix | the two bands in the title |

## Page 3: Guest Behaviour

Cards: Cancelled before, No prior cancellation, 2+ requests, Repeat guests

| Visual | Type | Field |
|---|---|---|
| Rate by special requests | Clustered column | special_requests |
| Rate by previous cancellations | Clustered column | prior_cancellations |
| New or repeat guest | Clustered column | guest_type |
| Rate by guest origin | Clustered column | guest_origin |

## Page 4: Segments and Seasons

Cards: Groups, Online agents, Direct, Corporate

| Visual | Type | Field |
|---|---|---|
| Rate by market segment | Clustered bar | market_segment |
| Rate by customer type | Clustered bar | customer_type |
| Rate by arrival month | Clustered column | arrival_month |
| Rate by length of stay | Clustered column | stay_band |

Where a field is written as a SQL expression, create it as a column first. Save as `hotel-cancellation-analysis.pbix`.
