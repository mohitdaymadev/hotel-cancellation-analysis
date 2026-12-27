# Tableau Public build guide

Connect to `tableau_extract.csv`.

Calculated field **Cancellation rate**: `SUM([is_canceled]) / COUNT([is_canceled])`

## Dashboard 1: Overview

- Bar sheet: `lead_band` against Cancellation rate. Title it "Booking lead time".
- Bar sheet: `market_segment` against Cancellation rate. Title it "Market segment".
- Bar sheet: `deposit_type` against Cancellation rate. Title it "Deposit type".
- KPI sheet: record count, event count and the rate.

## Dashboard 2: Risk drivers

- Highlight table: the two factors in `images/risk_heatmap.png`, colored by Cancellation rate.
- Bar sheet: Previous cancellations.
- Bar sheet: Special requests.
- Bar sheet: Hotel type.

Add filter actions between sheets, then File > Save to Tableau Public and put the link in the main README.
