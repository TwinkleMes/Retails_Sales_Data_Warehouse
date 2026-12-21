
-- STEP 4: DATA VALIDATION

USE Retail_Sales_DWH;

-- 1. ROW COUNTS

SELECT 'Dim_Customer' AS table_name,
       COUNT(*) AS row_count
FROM Dim_Customer

UNION ALL

SELECT 'Dim_Product', COUNT(*) FROM Dim_Product

UNION ALL

SELECT 'Dim_Store', COUNT(*) FROM Dim_Store

UNION ALL

SELECT 'Dim_Date', COUNT(*) FROM Dim_Date

UNION ALL

SELECT 'Fact_Sales', COUNT(*) FROM Fact_Sales;


-- 2. SOURCE VS LOADED SALES RECORDS

SELECT
    (SELECT COUNT(*) FROM stg_sales_transactions) AS source_rows,
    (SELECT COUNT(*) FROM Fact_Sales) AS fact_rows;


-- 3. CHECK DUPLICATE TRANSACTION LINES

SELECT
    transaction_id,
    product_key,
    COUNT(*) AS copies
FROM Fact_Sales
GROUP BY transaction_id, product_key
HAVING COUNT(*) > 1;


-- 4. CHECK FOREIGN KEY RELATIONSHIPS

SELECT
    SUM(c.customer_key IS NULL) AS bad_customer,
    SUM(p.product_key IS NULL) AS bad_product,
    SUM(s.store_key IS NULL) AS bad_store,
    SUM(d.date_key IS NULL) AS bad_date

FROM Fact_Sales f

LEFT JOIN Dim_Customer c
    ON c.customer_key = f.customer_key

LEFT JOIN Dim_Product p
    ON p.product_key = f.product_key

LEFT JOIN Dim_Store s
    ON s.store_key = f.store_key

LEFT JOIN Dim_Date d
    ON d.date_key = f.date_key;


-- 5. CHECK NET SALES CALCULATION

SELECT COUNT(*) AS wrong_amounts
FROM Fact_Sales
WHERE ABS(
    net_sales - (quantity * unit_price - discount)
) > 0.01;


-- 6. CHECK TOTAL REVENUE

SELECT
    SUM(net_sales) AS total_revenue
FROM Fact_Sales;


-- 7. UNKNOWN CUSTOMER RECORDS

SELECT COUNT(*) AS unknown_customer_lines
FROM Fact_Sales
WHERE customer_key = -1;
