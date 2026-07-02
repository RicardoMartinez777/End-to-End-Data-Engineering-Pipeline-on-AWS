-- ==================================================
-- Amazon Athena SQL Queries
-- AWS Data Lake ETL Pipeline
-- ==================================================


-- Preview orders table

SELECT *
FROM ecommerce_db.orders
LIMIT 10;


-- ==================================================
-- Total revenue and number of orders
-- ==================================================

SELECT
    SUM(total_amount) AS total_revenue,
    COUNT(*) AS total_orders
FROM ecommerce_db.orders;


-- ==================================================
-- Monthly sales analysis
-- ==================================================

SELECT
    DATE_TRUNC(
        'month',
        CAST(order_date AS DATE)
    ) AS month,
    SUM(total_amount) AS revenue,
    COUNT(*) AS orders
FROM ecommerce_db.orders
GROUP BY 1
ORDER BY 1;


-- ==================================================
-- Create optimized Parquet table (CTAS)
-- ==================================================

CREATE TABLE ecommerce_db.orders_parquet
WITH (
    format = 'PARQUET',
    external_location = 's3://mi-data-lake-ricardo-2026/processed/'
)
AS
SELECT *
FROM ecommerce_db.orders;