-- =========================
-- DATA QUALITY CHECKS
-- =========================

-- Orphan customers
SELECT COUNT(*)
FROM dm.fact_orders f
LEFT JOIN dm.dim_customers c
    ON f.customer_id = c.customer_id
WHERE c.customer_id IS NULL;

SELECT COUNT(*) AS orphan_products
FROM dm.fact_orders f
LEFT JOIN dm.dim_products p
    ON f.product_id = p.product_id
WHERE p.product_id IS NULL;


SELECT COUNT(*) AS orphan_dates
FROM dm.fact_orders f
LEFT JOIN dm.dim_date d
    ON f.date_id = d.date_id
WHERE d.date_id IS NULL;

SELECT
    d.year,
    d.month,
    SUM(f.total_item_value) AS gmv
FROM dm.fact_orders f
JOIN dm.dim_date d
    ON f.date_id = d.date_id
GROUP BY d.year, d.month
ORDER BY d.year, d.month;
