-- =========================
-- DATA MART
-- Star schema definition
-- =========================

DROP TABLE IF EXISTS dm.dim_customers;
CREATE TABLE dm.dim_customers AS
SELECT DISTINCT
    customer_id,
    customer_unique_id,
    customer_city,
    customer_state
FROM stg.customers;

DROP TABLE IF EXISTS dm.dim_products;

CREATE TABLE dm.dim_products AS
SELECT DISTINCT
    product_id,
    product_category,
    product_weight_g,
    product_length_cm,
    product_height_cm,
    product_width_cm
FROM stg.products;

DROP TABLE IF EXISTS dm.dim_date;

CREATE TABLE dm.dim_date AS
SELECT DISTINCT
    order_purchase_ts::date              AS date_id,
    EXTRACT(YEAR  FROM order_purchase_ts) AS year,
    EXTRACT(MONTH FROM order_purchase_ts) AS month,
    TO_CHAR(order_purchase_ts, 'Month')   AS month_name,
    EXTRACT(DAY FROM order_purchase_ts)   AS day,
    EXTRACT(DOW FROM order_purchase_ts)   AS day_of_week,
    TO_CHAR(order_purchase_ts, 'Day')     AS day_name
FROM stg.orders;

DROP TABLE IF EXISTS dm.fact_orders;

CREATE TABLE dm.fact_orders AS
SELECT
    o.order_id,
    o.customer_id,
    oi.product_id,
    o.order_purchase_ts::date      AS date_id,
    oi.price                       AS item_price,
    oi.freight_value,
    (oi.price + oi.freight_value)  AS total_item_value
FROM stg.orders o
JOIN stg.order_items oi
    ON o.order_id = oi.order_id
WHERE o.order_status = 'delivered';

