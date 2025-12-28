## Olist BI – GMV & Order Behavior Analysis

### Overview
End-to-end Business Intelligence project built using PostgreSQL and Power BI,
focused on **GMV dynamics**, order behavior, and category-level performance.
The project covers the full analytics workflow, from raw data preparation
to an analytics-ready star schema and executive dashboards.

---

### Architecture
CSV sources → raw → stg → dm (star schema)

- **raw**: original source tables
- **stg**: cleaned, typed, and enriched data
- **dm**: analytics data mart consumed by Power BI

---

### Key Metrics
- **GMV (Gross Merchandise Value)**
- Orders
- Units Sold
- Average Order Value (AOV)

> GMV includes product price and freight value. Shipping profitability
> cannot be inferred from the dataset and no revenue assumptions are made.

---

### Key Insights
- GMV decline in September is driven by **order volume contraction**, not pricing.
- The September AOV spike is explained by **a single high-value outlier order**.
- Cumulative GMV analysis shows **~50% of annual GMV achieved by mid-year**,
  indicating moderate seasonality and low dependency on Q4.
- Category-level analysis confirms that **no single category compensates for
  volume loss**, reinforcing the volume-driven nature of GMV growth.

---

### Tools & Technologies
- PostgreSQL
- SQL (analytics pipeline & data modeling)
- Power BI
- DAX
