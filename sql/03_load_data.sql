
-- STEP 3: LOAD DATA INTO THE DATA WAREHOUSE

USE Retail_Sales_DWH;

-- A. CREATE STAGING TABLES

DROP TABLE IF EXISTS stg_customers;

CREATE TABLE stg_customers (
    customer_id VARCHAR(10),
    customer_name VARCHAR(100),
    email VARCHAR(150),
    city VARCHAR(50),
    state VARCHAR(50),
    registration_date VARCHAR(20)
);

DROP TABLE IF EXISTS stg_products;

CREATE TABLE stg_products (
    product_id VARCHAR(10),
    product_name VARCHAR(100),
    category VARCHAR(50),
    unit_price VARCHAR(20),
    supplier_name VARCHAR(100)
);

DROP TABLE IF EXISTS stg_stores;

CREATE TABLE stg_stores (
    store_id VARCHAR(10),
    store_name VARCHAR(100),
    city VARCHAR(50),
    state VARCHAR(50),
    store_manager VARCHAR(100)
);

DROP TABLE IF EXISTS stg_sales_transactions;

CREATE TABLE stg_sales_transactions (
    transaction_id VARCHAR(12),
    customer_id VARCHAR(10),
    product_id VARCHAR(10),
    store_id VARCHAR(10),
    transaction_date DATE,
    quantity INT,
    unit_price DECIMAL(10,2),
    discount DECIMAL(10,2),
    payment_mode VARCHAR(20),
    line_total DECIMAL(12,2)
);

-- B. LOAD CLEANED CSV FILES
-- Run the MySQL command from the project root folder.

LOAD DATA LOCAL INFILE 'data/cleaned/customers_clean.csv'
INTO TABLE stg_customers
FIELDS TERMINATED BY ','
OPTIONALLY ENCLOSED BY '"'
LINES TERMINATED BY '\n'
IGNORE 1 ROWS;

LOAD DATA LOCAL INFILE 'data/cleaned/products_clean.csv'
INTO TABLE stg_products
FIELDS TERMINATED BY ','
OPTIONALLY ENCLOSED BY '"'
LINES TERMINATED BY '\n'
IGNORE 1 ROWS;

LOAD DATA LOCAL INFILE 'data/cleaned/stores_clean.csv'
INTO TABLE stg_stores
FIELDS TERMINATED BY ','
OPTIONALLY ENCLOSED BY '"'
LINES TERMINATED BY '\n'
IGNORE 1 ROWS;

LOAD DATA LOCAL INFILE 'data/cleaned/sales_transactions_clean.csv'
INTO TABLE stg_sales_transactions
FIELDS TERMINATED BY ','
OPTIONALLY ENCLOSED BY '"'
LINES TERMINATED BY '\n'
IGNORE 1 ROWS;

-- C. CREATE UNKNOWN CUSTOMER RECORD

INSERT IGNORE INTO Dim_Customer
(customer_key, customer_id, customer_name, city, state,
 effective_from)
VALUES
(-1, 'UNKNOWN', 'Unknown', 'Unknown', 'Unknown', '1900-01-01');

-- D. LOAD CUSTOMER DIMENSION

INSERT INTO Dim_Customer
(customer_id, customer_name, email, city, state,
 registration_date, effective_from)

SELECT
    customer_id,
    COALESCE(NULLIF(TRIM(customer_name), ''), 'Unknown'),
    NULLIF(TRIM(email), ''),
    COALESCE(NULLIF(TRIM(city), ''), 'Unknown'),
    COALESCE(NULLIF(TRIM(state), ''), 'Unknown'),
    NULLIF(registration_date, ''),
    COALESCE(NULLIF(registration_date, ''), '1900-01-01')
FROM stg_customers

ON DUPLICATE KEY UPDATE
    customer_name = VALUES(customer_name),
    email = VALUES(email),
    city = VALUES(city),
    state = VALUES(state);

-- E. LOAD PRODUCT DIMENSION

INSERT INTO Dim_Product
(product_id, product_name, category, unit_price, supplier_name)

SELECT
    product_id,
    product_name,
    category,
    NULLIF(unit_price, ''),
    COALESCE(NULLIF(TRIM(supplier_name), ''), 'Unknown')
FROM stg_products

ON DUPLICATE KEY UPDATE
    product_name = VALUES(product_name),
    category = VALUES(category),
    unit_price = VALUES(unit_price),
    supplier_name = VALUES(supplier_name);

-- F. LOAD STORE DIMENSION

INSERT INTO Dim_Store
(store_id, store_name, city, state, store_manager)

SELECT
    store_id,
    store_name,
    city,
    state,
    store_manager
FROM stg_stores

ON DUPLICATE KEY UPDATE
    store_name = VALUES(store_name),
    city = VALUES(city),
    state = VALUES(state),
    store_manager = VALUES(store_manager);

-- G. POPULATE DATE DIMENSION

INSERT IGNORE INTO Dim_Date
(date_key, full_date, day_num, day_name, month_num,
 month_name, quarter_num, year_num, is_weekend)

SELECT
    CAST(DATE_FORMAT(calendar_date, '%Y%m%d') AS UNSIGNED),
    calendar_date,
    DAY(calendar_date),
    DAYNAME(calendar_date),
    MONTH(calendar_date),
    MONTHNAME(calendar_date),
    QUARTER(calendar_date),
    YEAR(calendar_date),
    IF(DAYOFWEEK(calendar_date) IN (1,7), 1, 0)

FROM (
    SELECT DISTINCT transaction_date AS calendar_date
    FROM stg_sales_transactions
    WHERE transaction_date IS NOT NULL
) AS dates;

-- H. FILL MISSING CUSTOMER IDs WITH THE
-- CUSTOMER FROM ANOTHER LINE OF THE SAME TRANSACTION

UPDATE stg_sales_transactions AS s
JOIN (
    SELECT
        transaction_id,
        MAX(NULLIF(customer_id, '')) AS customer_id
    FROM stg_sales_transactions
    GROUP BY transaction_id
) AS t
ON s.transaction_id = t.transaction_id

SET s.customer_id = t.customer_id
WHERE s.customer_id IS NULL OR s.customer_id = '';

-- I. LOAD SALES FACT TABLE

INSERT INTO Fact_Sales
(transaction_id, customer_key, product_key, store_key,
 date_key, quantity, unit_price, discount,
 net_sales, payment_mode)

SELECT
    s.transaction_id,
    COALESCE(c.customer_key, -1),
    p.product_key,
    st.store_key,
    d.date_key,
    s.quantity,
    s.unit_price,
    s.discount,
    s.line_total,
    s.payment_mode

FROM stg_sales_transactions s

LEFT JOIN Dim_Customer c
    ON c.customer_id = s.customer_id
    AND c.is_current = 1

JOIN Dim_Product p
    ON p.product_id = s.product_id

JOIN Dim_Store st
    ON st.store_id = s.store_id

JOIN Dim_Date d
    ON d.full_date = s.transaction_date

ON DUPLICATE KEY UPDATE
    quantity = VALUES(quantity),
    unit_price = VALUES(unit_price),
    discount = VALUES(discount),
    net_sales = VALUES(net_sales),
    payment_mode = VALUES(payment_mode);
