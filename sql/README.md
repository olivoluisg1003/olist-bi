# SQL Analytics Pipeline

This folder contains the SQL pipeline used to transform the Olist dataset
from raw source tables into an analytics-ready star schema, designed to
support BI analysis and reporting.

---

## Architecture Overview

The pipeline follows a layered architecture:

- **raw**  
  Original source tables loaded without modification.

- **stg (staging)**  
  Data cleaning, type casting, and light enrichment.
  No business logic is applied at this stage.

- **dm (data mart)**  
  Analytics layer implementing a star schema used by Power BI.

---

## Execution Order

The SQL scripts are designed to be executed in the following order:

1. `01_schemas.sql`  
   Creates the required schemas (`raw`, `stg`, `dm`).

2. `02_staging.sql`  
   Cleans and standardizes source tables:
   - Timestamp normalization
   - Numeric casting for monetary fields
   - Product category translation (Portuguese → English)

3. `03_datamart.sql`  
   Builds the star schema:
   - Dimension tables (`dim_customers`, `dim_products`, `dim_date`)
   - Fact table (`fact_orders`) filtered to delivered orders only

4. `04_validations.sql`  
   Data quality checks and sanity validations.

---

## Key Design Decisions

- Only **delivered orders** are included in the fact table to reflect
  completed transactions.
- **GMV** is calculated at **order-item level** as:

- Shipping cost is included in GMV due to dataset limitations; no
profitability assumptions are made.
- Product categories are translated to English while preserving the
original Portuguese category for traceability.
- A dedicated **date dimension** is created to avoid BI-side date logic.
- Referential integrity checks ensure analytical consistency.

---

## Data Quality Checks

The validation script verifies:

- No orphan records between fact and dimension tables
- Consistency of date references
- Aggregated GMV evolution by year and month

Expected result for orphan checks: **0 records**.

---

## Output

The final output is an analytics-ready star schema in the `dm` schema,
consumed directly by Power BI for dashboarding and analysis.
