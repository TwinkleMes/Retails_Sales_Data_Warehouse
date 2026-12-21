
-- STEP 5: BUSINESS ANALYSIS

USE Retail_Sales_DWH;

-- 1. TOTAL REVENUE, TRANSACTIONS AND AVERAGE VALUE

SELECT
    SUM(net_sales) AS total_revenue,
    COUNT(DISTINCT transaction_id) AS total_transactions,
    ROUND(
        SUM(net_sales) /
        NULLIF(COUNT(DISTINCT transaction_id), 0), 2
    ) AS average_transaction_value
FROM Fact_Sales;


-- 2. TOP 10 PRODUCTS BY QUANTITY SOLD

SELECT
    p.product_id,
    p.product_name,
    SUM(f.quantity) AS units_sold
FROM Fact_Sales f
JOIN Dim_Product p
    ON f.product_key = p.product_key
GROUP BY p.product_id, p.product_name
ORDER BY units_sold DESC
LIMIT 10;


-- 3. TOP 5 CUSTOMERS BY PURCHASE VALUE

SELECT
    c.customer_id,
    c.customer_name,
    SUM(f.net_sales) AS total_value
FROM Fact_Sales f
JOIN Dim_Customer c
    ON f.customer_key = c.customer_key
WHERE f.customer_key <> -1
GROUP BY c.customer_id, c.customer_name
ORDER BY total_value DESC
LIMIT 5;


-- 4. MONTHLY REVENUE

SELECT
    d.year_num,
    d.month_num,
    d.month_name,
    SUM(f.net_sales) AS revenue
FROM Fact_Sales f
JOIN Dim_Date d
    ON f.date_key = d.date_key
GROUP BY d.year_num, d.month_num, d.month_name
ORDER BY d.year_num, d.month_num;


-- 5. HIGHEST REVENUE MONTH

SELECT
    d.year_num,
    d.month_name,
    SUM(f.net_sales) AS revenue
FROM Fact_Sales f
JOIN Dim_Date d
    ON f.date_key = d.date_key
GROUP BY d.year_num, d.month_num, d.month_name
ORDER BY revenue DESC
LIMIT 1;


-- 6. STORE RANKING BY REVENUE

SELECT
    s.store_name,
    SUM(f.net_sales) AS revenue,
    RANK() OVER (
        ORDER BY SUM(f.net_sales) DESC
    ) AS revenue_rank
FROM Fact_Sales f
JOIN Dim_Store s
    ON f.store_key = s.store_key
GROUP BY s.store_id, s.store_name
ORDER BY revenue_rank;


-- 7. CATEGORY REVENUE AND PERCENTAGE CONTRIBUTION

SELECT
    p.category,
    SUM(f.net_sales) AS revenue,
    ROUND(
        100 * SUM(f.net_sales) /
        NULLIF(SUM(SUM(f.net_sales)) OVER (), 0), 2
    ) AS percentage_contribution
FROM Fact_Sales f
JOIN Dim_Product p
    ON f.product_key = p.product_key
GROUP BY p.category
ORDER BY revenue DESC;


-- 8. CUSTOMERS WITH NO PURCHASES

SELECT
    c.customer_id,
    c.customer_name,
    c.city
FROM Dim_Customer c
LEFT JOIN Fact_Sales f
    ON f.customer_key = c.customer_key
WHERE f.sales_key IS NULL
AND c.is_current = 1
AND c.customer_key <> -1;


-- 9. PRODUCTS NEVER SOLD

SELECT
    p.product_id,
    p.product_name,
    p.category
FROM Dim_Product p
LEFT JOIN Fact_Sales f
    ON f.product_key = p.product_key
WHERE f.sales_key IS NULL;


-- 10. TOTAL DISCOUNT BY STORE

SELECT
    s.store_name,
    SUM(f.discount) AS total_discount
FROM Fact_Sales f
JOIN Dim_Store s
    ON f.store_key = s.store_key
GROUP BY s.store_id, s.store_name
ORDER BY total_discount DESC;


-- 11. CUSTOMERS SPENDING ABOVE AVERAGE

WITH customer_totals AS (
    SELECT
        c.customer_id,
        c.customer_name,
        SUM(f.net_sales) AS total_value
    FROM Fact_Sales f
    JOIN Dim_Customer c
        ON f.customer_key = c.customer_key
    WHERE f.customer_key <> -1
    GROUP BY c.customer_id, c.customer_name
)

SELECT *
FROM customer_totals
WHERE total_value > (
    SELECT AVG(total_value)
    FROM customer_totals
)
ORDER BY total_value DESC;
