-- =========================
-- STAGING LAYER
-- Data cleaning and typing
-- =========================

DROP TABLE IF EXISTS stg.orders;
CREATE TABLE stg.orders AS
SELECT
    order_id,
    customer_id,
    order_status,
    order_purchase_timestamp::timestamp AS order_purchase_ts,
    order_approved_at::timestamp AS order_approved_ts,
    order_delivered_carrier_date::timestamp AS order_delivered_carrier_ts,
    order_delivered_customer_date::timestamp AS order_delivered_customer_ts,
    order_estimated_delivery_date::timestamp AS order_estimated_delivery_ts
FROM raw.orders;

DROP TABLE IF EXISTS stg.order_items;

CREATE TABLE stg.order_items AS
SELECT
    order_id,
    order_item_id::int                AS order_item_id,
    product_id,
    seller_id,
    shipping_limit_date::timestamp    AS shipping_limit_ts,
    price::numeric(10,2)              AS price,
    freight_value::numeric(10,2)      AS freight_value
FROM raw.order_items;

DROP TABLE IF EXISTS stg.order_payments;

CREATE TABLE stg.order_payments AS
SELECT
    order_id,
    payment_sequential::int        AS payment_sequential,
    payment_type,
    payment_installments::int      AS payment_installments,
    payment_value::numeric(10,2)   AS payment_value
FROM raw.order_payments;

DROP TABLE IF EXISTS stg.customers;

CREATE TABLE stg.customers AS
SELECT
    customer_id,
    customer_unique_id,
    customer_zip_code_prefix,
    customer_city,
    customer_state
FROM raw.customers;

DROP TABLE IF EXISTS stg.products;

CREATE TABLE stg.products AS
SELECT
    p.product_id,
    p.product_category_name,
    ct.product_category_name_english AS product_category,
    p.product_weight_g::int          AS product_weight_g,
    p.product_length_cm::int         AS product_length_cm,
    p.product_height_cm::int         AS product_height_cm,
    p.product_width_cm::int          AS product_width_cm
FROM raw.products p
LEFT JOIN raw.category_translation ct
    ON p.product_category_name = ct.product_category_name;

DROP TABLE IF EXISTS stg.sellers;

CREATE TABLE stg.sellers AS
SELECT
    seller_id,
    seller_zip_code_prefix,
    seller_city,
    seller_state
FROM raw.sellers;

DROP TABLE IF EXISTS stg.order_reviews;

CREATE TABLE stg.order_reviews AS
SELECT
    review_id,
    order_id,
    review_score::int               AS review_score,
    review_creation_date::timestamp AS review_creation_ts,
    review_answer_timestamp::timestamp AS review_answer_ts
FROM raw.order_reviews;
