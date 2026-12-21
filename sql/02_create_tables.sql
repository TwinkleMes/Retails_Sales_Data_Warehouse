
-- STEP 2: CREATE STAR SCHEMA TABLES

USE Retail_Sales_DWH;

-- 1. CUSTOMER DIMENSION
CREATE TABLE IF NOT EXISTS Dim_Customer (
    customer_key INT AUTO_INCREMENT PRIMARY KEY,
    customer_id VARCHAR(10) NOT NULL,
    customer_name VARCHAR(100) NOT NULL,
    email VARCHAR(150),
    city VARCHAR(50) NOT NULL,
    state VARCHAR(50) NOT NULL,
    registration_date DATE,
    effective_from DATE NOT NULL,
    effective_to DATE NOT NULL DEFAULT '9999-12-31',
    is_current TINYINT NOT NULL DEFAULT 1,
    UNIQUE KEY uq_customer (customer_id, effective_from)
);

-- 2. PRODUCT DIMENSION
CREATE TABLE IF NOT EXISTS Dim_Product (
    product_key INT AUTO_INCREMENT PRIMARY KEY,
    product_id VARCHAR(10) NOT NULL UNIQUE,
    product_name VARCHAR(100) NOT NULL,
    category VARCHAR(50) NOT NULL,
    unit_price DECIMAL(10,2),
    supplier_name VARCHAR(100) NOT NULL
);

-- 3. STORE DIMENSION
CREATE TABLE IF NOT EXISTS Dim_Store (
    store_key INT AUTO_INCREMENT PRIMARY KEY,
    store_id VARCHAR(10) NOT NULL UNIQUE,
    store_name VARCHAR(100) NOT NULL,
    city VARCHAR(50) NOT NULL,
    state VARCHAR(50) NOT NULL,
    store_manager VARCHAR(100) NOT NULL
);

-- 4. DATE DIMENSION
CREATE TABLE IF NOT EXISTS Dim_Date (
    date_key INT PRIMARY KEY,
    full_date DATE NOT NULL UNIQUE,
    day_num TINYINT NOT NULL,
    day_name VARCHAR(10) NOT NULL,
    month_num TINYINT NOT NULL,
    month_name VARCHAR(10) NOT NULL,
    quarter_num TINYINT NOT NULL,
    year_num SMALLINT NOT NULL,
    is_weekend TINYINT NOT NULL
);

-- 5. SALES FACT TABLE
-- Grain: One row per product line in a sales transaction.

CREATE TABLE IF NOT EXISTS Fact_Sales (
    sales_key BIGINT AUTO_INCREMENT PRIMARY KEY,
    transaction_id VARCHAR(12) NOT NULL,
    customer_key INT NOT NULL,
    product_key INT NOT NULL,
    store_key INT NOT NULL,
    date_key INT NOT NULL,
    quantity INT NOT NULL,
    unit_price DECIMAL(10,2) NOT NULL,
    discount DECIMAL(10,2) NOT NULL,
    net_sales DECIMAL(12,2) NOT NULL,
    payment_mode VARCHAR(20) NOT NULL,

    UNIQUE KEY uq_line (transaction_id, product_key),

    FOREIGN KEY (customer_key)
        REFERENCES Dim_Customer(customer_key),

    FOREIGN KEY (product_key)
        REFERENCES Dim_Product(product_key),

    FOREIGN KEY (store_key)
        REFERENCES Dim_Store(store_key),

    FOREIGN KEY (date_key)
        REFERENCES Dim_Date(date_key)
);
