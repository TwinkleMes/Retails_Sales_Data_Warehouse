# RETAIL SALES DATA WAREHOUSE
## Complete Project Report

### 1. Abstract

The Retail Sales Data Warehouse project focuses on designing and developing a centralized data warehouse for retail sales information.

The system integrates customer, product, store, and sales transaction datasets into a structured MySQL database. Python and Pandas are used for data exploration and cleaning, while SQL is used for database creation, data loading, validation, and business analysis.

The warehouse follows a Star Schema architecture consisting of four dimension tables and one central fact table. The solution supports business analysis such as revenue calculation, product performance, customer purchasing behavior, and store performance.

### 2. Introduction

Retail businesses generate large amounts of data through customer purchases, product sales, and store operations.

Managing this information across separate datasets makes it difficult to perform consistent business analysis.

A Data Warehouse provides a centralized environment where information can be organized, integrated, and analyzed efficiently.

This project develops a Retail Sales Data Warehouse using Python, MySQL, and SQL, with Power BI planned for visualization.

### 3. Problem Statement

Retail sales information is stored across multiple datasets, making it difficult to obtain a unified view of business performance.

The project addresses the following problems:

- Data is distributed across separate files.
- Source records may contain missing or inconsistent values.
- Sales information needs to be connected with customers, products, stores, and dates.
- Business users need reliable sales and revenue analysis.
- Historical sales information needs to be organized for reporting.

### 4. Project Objectives

1. Explore the provided retail datasets.
2. Identify data quality issues.
3. Clean and standardize source records.
4. Design a Star Schema Data Warehouse.
5. Create a MySQL database.
6. Implement dimension and fact tables.
7. Load cleaned data into the warehouse.
8. Perform data validation.
9. Develop SQL queries for business analysis.
10. Prepare a dashboard for visual reporting.

### 5. Dataset Description

The project uses four datasets.

| Dataset | Description | Records |
|---|---|---:|
| Customers | Customer details | 10,000 |
| Products | Product information | 520 |
| Stores | Store details | 5 |
| Sales Transactions | Sales transaction lines | 101,503 |

**Total source records: 112,028**

### 6. Technologies Used

| Technology | Application |
|---|---|
| Python | Data exploration and cleaning |
| Pandas | Data processing |
| MySQL | Relational Data Warehouse |
| MySQL Workbench | Database management |
| SQL | Data loading and business analysis |
| Power BI | Dashboard development |
| Visual Studio Code | Code development |
| Git | Version control |
| GitHub | Project repository and collaboration |

### 7. System Architecture

The project follows an end-to-end data engineering workflow.

**Source Datasets → Data Exploration → Data Cleaning → MySQL Data Warehouse → SQL Analysis → Dashboard**

#### 7.1 Data Exploration

Python and Pandas are used to understand the structure and quality of the source datasets.

The exploration process includes:

- Record counts and column names.
- Data types.
- Missing values.
- Duplicate records.
- Invalid numeric values.
- Dataset structure and consistency.

#### 7.2 Data Cleaning

The source datasets are cleaned and standardized before warehouse loading.

The process includes missing-value handling, duplicate detection, text standardization, date validation, and numeric validation.

### 8. Data Warehouse Design

The project uses a Star Schema architecture.

A Star Schema contains a central fact table connected to multiple dimension tables.

#### 8.1 Dimension Tables

**Dim_Customer**

Stores customer information such as customer identifier, name, email, city, and state.

**Dim_Product**

Stores product information such as product identifier, product name, category, unit price, and supplier.

**Dim_Store**

Stores store information such as store identifier, store name, city, state, and store manager.

**Dim_Date**

Stores date-related information such as full date, day, month, quarter, and year.

#### 8.2 Fact Table

**Fact_Sales**

Stores sales transaction details and foreign keys connecting the dimension tables.

The fact table includes:

- Transaction ID
- Customer Key
- Product Key
- Store Key
- Date Key
- Quantity
- Unit Price
- Discount
- Net Sales
- Payment Mode

#### 8.3 Fact Table Grain

The grain of the Fact_Sales table is **one record per product line within a sales transaction**.

#### 8.4 Sales Calculation

Net Sales = (Quantity × Unit Price) − Discount

### 9. Database Design

**Database Name:** Retail_Sales_DWH

The database contains five main tables:

1. Dim_Customer
2. Dim_Product
3. Dim_Store
4. Dim_Date
5. Fact_Sales

Dimension tables use surrogate keys to establish warehouse relationships. The fact table references these keys through foreign key constraints.

### 10. Data Loading Process

The data loading process follows these stages:

1. Prepare the cleaned source CSV files.
2. Create staging tables.
3. Load source records into staging tables.
4. Populate dimension tables.
5. Populate the date dimension.
6. Load sales records into Fact_Sales.
7. Establish dimension key relationships.
8. Validate loaded records.

Dimension tables are populated before the fact table to maintain referential integrity.

### 11. Data Validation

The following checks are included:

- Source and destination record counts.
- Duplicate fact records.
- Missing dimension relationships.
- Orphan foreign keys.
- Net sales calculation accuracy.
- Unknown customer references.
- Total sales revenue.

These checks help ensure that the warehouse contains consistent and reliable information.

### 12. Business Analysis

SQL queries are designed to answer important business questions:

1. What is the total sales revenue?
2. How many transactions were completed?
3. Which are the top 10 selling products?
4. Who are the top 5 customers by spending?
5. What is the monthly sales trend?
6. Which store generates the highest revenue?
7. Which product category generates the most revenue?
8. What is the average transaction value?
9. Which customers have never purchased?
10. Which products have never been sold?
11. What is the total discount given by each store?
12. Which month generated the highest revenue?
13. What is the revenue contribution of each category?
14. How do stores rank based on revenue?
15. Which customers spend more than the average customer?

### 13. Expected Dashboard Components

The Power BI dashboard is designed to display:

- Total Revenue.
- Total Transactions.
- Total Customers.
- Total Products.
- Monthly Revenue Trend.
- Top-Selling Products.
- Category-Wise Revenue.
- Store-Wise Performance.

### 14. Project Deliverables

The project includes:

- Raw source datasets.
- Python exploration scripts.
- Python cleaning scripts.
- MySQL database creation scripts.
- Table creation scripts.
- Data loading scripts.
- Validation SQL scripts.
- Business analysis SQL scripts.
- Star Schema architecture diagram.
- Data quality report.
- Project report.
- Individual contribution report.
- Dashboard.
- Screenshots.
- README documentation.
- GitHub repository.

### 15. Conclusion

The Retail Sales Data Warehouse project demonstrates an end-to-end data engineering workflow.

It combines data exploration, cleaning, relational database design, warehouse loading, validation, and business analysis.

The Star Schema provides a structured approach to connecting retail transactions with customers, products, stores, and dates.

The project helps demonstrate how raw retail information can be transformed into organized data suitable for business intelligence and decision-making.