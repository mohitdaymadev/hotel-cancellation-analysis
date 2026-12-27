![Hotel Booking Cancellation Analysis](images/banner.png)

**Which bookings are likely to cancel, and what can a hotel do earlier?**

[Problem](#business-problem) · [Insights](#key-insights) · [Dashboards](#dashboards) · [SQL](#sql-highlight) · [Actions](#recommendations) · [Run it](#how-to-reproduce)

## Business problem
- Which booking features go with cancellation?
- When in the booking window is risk highest?
- Where should the hotel act first?

## Results at a glance
| Bookings analyzed | Cancellations | Cancellation rate |
|---|---|---|
| 119,209 | 44,199 | 37.1% |

## Dataset
Hotel booking demand, two hotels in Portugal, arrivals July 2015 to August 2017 (Antonio, Almeida and Nunes, 2019). Copy used: https://github.com/rfordatascience/tidytuesday

| Table | Rows | Contents |
|---|---|---|
| `bookings` | 119,390 | Dates, lead time, segment, deposit, guest history, rate |

Bookings with no guests or a negative nightly rate are removed. See the [data dictionary](docs/DATA_DICTIONARY.md).

## Workflow
![Workflow](images/workflow.png)

## Data model
![Data model](images/data_model.png)

## Key insights
![Key insights](images/key_insights.png)

## Where risk combines
![Heatmap](images/risk_heatmap.png)

## Dashboards
> The dashboard images are design previews generated from the project data.

### 1. Cancellation Overview
![Cancellation Overview](images/dashboard_1.png)

### 2. Booking Window and Terms
![Booking Window and Terms](images/dashboard_2.png)

### 3. Guest Behaviour
![Guest Behaviour](images/dashboard_3.png)

### 4. Segments and Seasons
![Segments and Seasons](images/dashboard_4.png)

## SQL highlight
```sql
WITH m AS (SELECT substr(arrival_date,1,7) AS month, COUNT(*) AS bookings, SUM(is_canceled) AS cancelled,
  SUM(booking_value*is_canceled) AS lost_value FROM fact_bookings GROUP BY 1)
SELECT month, bookings, cancelled, ROUND(100.0*cancelled/bookings,1) AS rate_pct, ROUND(lost_value,0) AS lost_value,
  ROUND(SUM(lost_value) OVER (ORDER BY month),0) AS running_lost_value FROM m ORDER BY month;
```

## Recommendations
![Action plan](images/action_plan.png)

1. **Reconfirm early:** Contact guests with long lead times before arrival.
2. **Review groups:** Set clearer release dates and terms for group blocks.
3. **Flag history:** Ask for a deposit from guests who cancelled before and test the effect.
4. **Check records:** Audit how non-refundable bookings are recorded.

## Excel workbook
`excel/hotel-cancellation-analysis.xlsx` holds a summary of rate gaps, factor breakdowns with charts, a risk matrix and a what-if scenario with editable assumptions.

## Limitations
- Two hotels in one country, 2015-2017.
- Cancelled value is booked value, not proven lost revenue.
- The source has identical-looking rows and no booking ID, so they are kept.
- Special requests can change after booking. Associations only.

## How to reproduce
1. In [DB Browser for SQLite](https://sqlitebrowser.org), import every CSV in `data/` as a table with the same name (column names in first line).
2. Run the files in `sql/` in order, writing changes after script 02.
3. Follow [the Power BI guide](powerbi/BUILD_GUIDE.md) and [the Tableau guide](tableau/BUILD_GUIDE.md).

## Repository structure
```
├── data/        source tables
├── sql/         quality checks, data model, analysis
├── excel/       KPI workbook and scenario
├── powerbi/     model tables, DAX, theme, guide
├── tableau/     extract and guide
├── images/      banner, diagrams, previews
└── docs/        data dictionary
```

## Data credit
Antonio, N., Almeida, A., Nunes, L. (2019). Hotel booking demand datasets. Data in Brief, 22.
