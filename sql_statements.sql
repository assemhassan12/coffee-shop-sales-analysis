CREATE TABLE coffee_shop_sales(
    transaction_id INT,
    transaction_date DATE,
    transaction_time TIME,
    transaction_qty INT,
    store_id INT,
    store_location VARCHAR(100),
    product_id INT,
    unit_price NUMERIC(5,2),
    product_category VARCHAR(100),
    product_type VARCHAR(100),
    product_detail VARCHAR(100)
);

COPY coffee_shop_sales
FROM 'C:\portfolio_projects\mavens_analytics\coffee_shop_sales\csv_files\coffee_shop_sales.csv'
WITH (FORMAT CSV, HEADER TRUE, DELIMITER ',');

-- =============================================================================================
-- Business Questions:

-- How have the coffee shop sales trended over time?

-- Which days of the week tend to be busiest, and why do you think that's the case?

-- What times of day tend to be most popular? Does the same trend hold across all locations?

-- Which products are sold most and least often? Which drive the most revenue for the business?
-- =============================================================================================

-- 1. Monthly Sales Trends:
CREATE OR REPLACE VIEW vw_months_sales_trends AS
SELECT
    TRIM(TO_CHAR(transaction_date, 'Month')) AS month_name,
    EXTRACT(MONTH FROM transaction_date) AS month_number,
    COUNT(transaction_id) AS orders_count,
    ROUND(SUM(unit_price * transaction_qty)::NUMERIC, 2) AS total_revenue,
    ROUND(SUM(unit_price * transaction_qty)::NUMERIC / COUNT(DISTINCT transaction_date), 2) revenue_per_day
FROM
    coffee_shop_sales
GROUP BY
    month_name,
    month_number
ORDER BY
    month_number;

-- 2. Busiest Days of the Week:
CREATE OR REPLACE VIEW vw_daily_sales AS
SELECT
    TRIM(TO_CHAR(transaction_date, 'Day')) AS day_name,
    EXTRACT(ISODOW FROM transaction_date) AS day_number,
    COUNT(transaction_id) AS orders_count,
    ROUND(COUNT(transaction_id)::NUMERIC / COUNT(DISTINCT transaction_date), 2) AS daily_avg
FROM
    coffee_shop_sales
GROUP BY
    day_name,
    day_number
ORDER BY
    day_number;

-- 3. Popular hours across Locations:
CREATE OR REPLACE VIEW vw_hourly_sales AS 
SELECT
    store_location,
    EXTRACT(HOUR FROM transaction_time) AS hour_of_day,
    COUNT(transaction_id) AS orders_count,
    ROUND(COUNT(transaction_id)::NUMERIC / COUNT(DISTINCT transaction_date), 2) AS hourly_avg_orders,
    ROUND(SUM(unit_price * transaction_qty)::NUMERIC / COUNT(DISTINCT transaction_date), 2) avg_hourly_revenue
FROM
    coffee_shop_sales
GROUP BY
    store_location,
    hour_of_day
ORDER BY
    store_location,
    hour_of_day;

-- 4. Product Performance:
CREATE OR REPLACE VIEW vw_product_performance AS 
SELECT
    product_id,
    product_category,
    product_detail,
    COUNT(transaction_id) AS times_sold,
    SUM(transaction_qty) AS quantity_sold,
    ROUND(SUM(unit_price * transaction_qty)::NUMERIC, 2) AS total_revenue
FROM
    coffee_shop_sales
GROUP BY
    product_id,
    product_category,
    product_detail
ORDER BY
    total_revenue DESC;