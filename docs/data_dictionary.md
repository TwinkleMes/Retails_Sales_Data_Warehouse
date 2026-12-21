# Data Dictionary
## Retail Sales Data Warehouse

### 1. Project Overview

The Retail Sales Data Warehouse is designed to organize retail sales information for reporting, analysis, and business decision-making.

The warehouse follows a Star Schema consisting of one central fact table and four dimension tables.

**Database Name:** `Retail_Sales_DWH`

**Database Technology:** MySQL

**Schema Type:** Star Schema

### 2. Database Tables

| Table Name | Description |
|---|---|
| Fact_Sales | Stores sales transaction details and numerical measures. |
| Dim_Customer | Stores customer-related information. |
| Dim_Product | Stores product-related information. |
| Dim_Store | Stores store-related information. |
| Dim_Date | Stores calendar and date-related information. |

---

### 3. Dimension Tables

#### 3.1 Dim_Customer

Stores descriptive information about customers.

| Column Name | Description |
|---|---|
| customer_key | Unique warehouse-generated customer key (Primary Key). |
| customer_id | Original customer identifier from the source dataset. |
| customer_name | Name of the customer. |
| email | Customer email address. |
| city | Customer's city. |
| state | Customer's state. |
| registration_date | Date when the customer registered. |
| effective_from | Date from which this customer record is valid. |
| effective_to | Date until which this customer record is valid. |
| is_current | Indicates whether the record is the current customer version. |

**Purpose:** Supports customer-based sales analysis and historical customer tracking using Slowly Changing Dimension (SCD) Type 2, if implemented.

#### 3.2 Dim_Product

Stores descriptive information about products.

| Column Name | Description |
|---|---|
| product_key | Unique warehouse-generated product key (Primary Key). |
| product_id | Original product identifier from the source dataset. |
| product_name | Name of the product. |
| category | Product category. |
| unit_price | Selling price per unit. |
| supplier_name | Name of the product supplier. |

**Purpose:** Supports analysis of product performance, category sales, and product revenue.

#### 3.3 Dim_Store

Stores information about retail stores.

| Column Name | Description |
|---|---|
| store_key | Unique warehouse-generated store key (Primary Key). |
| store_id | Original store identifier from the source dataset. |
| store_name | Name of the store. |
| city | City where the store is located. |
| state | State where the store is located. |
| store_manager | Name of the store manager. |

**Purpose:** Supports location-based sales analysis and store performance comparisons.

#### 3.4 Dim_Date

Stores calendar information used for time-based analysis.

| Column Name | Description |
|---|---|
| date_key | Numeric date identifier in YYYYMMDD format (Primary Key). |
| full_date | Complete calendar date. |
| day_num | Numeric day of the month. |
| day_name | Name of the day. |
| month_num | Numeric month. |
| month_name | Name of the month. |
| quarter_num | Quarter of the year. |
| year_num | Calendar year. |
| is_weekend | Indicates whether the date falls on a weekend. |

**Purpose:** Supports daily, monthly, quarterly, and yearly sales analysis.

---

### 4. Fact Table

#### 4.1 Fact_Sales

The central table of the Retail Sales Data Warehouse. It stores sales transaction details and connects the four dimension tables.

| Column Name | Description |
|---|---|
| sales_key | Unique sales record identifier (Primary Key). |
| transaction_id | Original sales transaction identifier. |
| customer_key | References Dim_Customer (Foreign Key). |
| product_key | References Dim_Product (Foreign Key). |
| store_key | References Dim_Store (Foreign Key). |
| date_key | References Dim_Date (Foreign Key). |
| quantity | Number of product units sold. |
| unit_price | Price per unit at the time of sale. |
| discount | Discount amount for the product line. |
| net_sales | Final sales amount after discount. |
| payment_mode | Payment method used for the transaction. |

**Purpose:** Supports sales, revenue, quantity, discount, customer, product, store, and time-based analysis.

### 5. Fact Table Grain

The grain of the Fact_Sales table is:

**One record per product line within a sales transaction.**

This means that if a customer purchases three different products in one transaction, the fact table contains three separate product-line records.

### 6. Business Calculations

**Net Sales Formula:**

Net Sales = (Quantity × Unit Price) − Discount

Example:

- Quantity = 2
- Unit Price = ₹1,000
- Discount = ₹100

Net Sales = (2 × 1,000) − 100 = ₹1,900

### 7. Key Definitions

| Term | Meaning |
|---|---|
| Primary Key (PK) | Uniquely identifies each record in a table. |
| Foreign Key (FK) | Connects a table to another table. |
| Fact Table | Stores measurable business events and numerical values. |
| Dimension Table | Stores descriptive information used for analysis. |
| Star Schema | A data warehouse design with a central fact table connected to dimension tables. |
| SCD Type 2 | Maintains historical versions of dimension records. |
| Data Warehouse | A centralized system designed for reporting and analytical queries. |

### 8. Table Relationships

The Fact_Sales table is connected to the four dimension tables:

- Dim_Customer.customer_key → Fact_Sales.customer_key
- Dim_Product.product_key → Fact_Sales.product_key
- Dim_Store.store_key → Fact_Sales.store_key
- Dim_Date.date_key → Fact_Sales.date_key

Each dimension record can be associated with multiple sales fact records. These are one-to-many relationships.

### 9. Conclusion

This data dictionary documents the planned structure of the Retail Sales Data Warehouse. It provides a common reference for database development, SQL queries, data validation, dashboard development, and project documentation.