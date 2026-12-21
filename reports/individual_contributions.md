# Day 1 Hackathon – Individual Contribution Report: Member 1

**Project:** Retail Sales Data Warehouse Development  
**Date:** 21-12-2026  
**Role:** Member 1 – Python Data Exploration & Cleaning  
**Technologies Used:** Python, Pandas  

---

## 1. Problem Statement & Business Scenario

A retail company operates multiple stores across different cities and maintains separate datasets for customer details, product information, store details, and daily sales transactions. Management currently faces the following challenges:
* Customer information is duplicated across different datasets.
* Sales records contain missing and incorrect values.
* Product and customer information is not properly integrated.
* Generating monthly and yearly sales reports takes considerable time.
* Management cannot easily identify the best-performing products and stores.
* Historical sales information is difficult to analyse.
* There is no centralised data warehouse to maintain business information.

**Project Objective:**  
Develop a centralised Retail Sales Data Warehouse using Python, Pandas, MySQL, SQL, and Power BI/Excel that cleans and integrates all retail datasets, stores them in a structured Star Schema, performs business analysis using SQL, and presents meaningful insights through a dashboard.

---

## 2. Member 1 Responsibilities & Overview

As **Member 1**, my primary responsibility was to serve as the entry point of the data engineering pipeline. I handled all four raw input CSV datasets using **Python and Pandas** to explore their structure, identify data-quality issues, apply business rules for cleaning and transformation, calculate key financial metrics, and export clean, warehouse-ready CSV files for Member 2 to load into MySQL.

---

## 3. Detailed Subtopic Explanation of Work Completed

### 3.1 Loading the Input Datasets
All four raw source datasets were loaded into Pandas DataFrames from the `data/raw/` directory while keeping the original files completely unchanged:
1. **`customers.csv`** – Customer ID, name, email, city, state, and registration date.
2. **`products.csv`** – Product ID, name, category, unit price, and supplier name.
3. **`stores.csv`** – Store ID, name, city, state, and store manager.
4. **`sales_transactions.csv`** – Transaction ID, customer ID, product ID, store ID, transaction date, quantity, unit price, discount, and payment mode.

### 3.2 Data Exploration & Profiling (`explore_data.py`)
Before applying any cleaning rules, I performed thorough Exploratory Data Analysis (EDA) on all four datasets to understand their structure and anomalies:
* **Dimensions (Shape):** Displayed the total number of rows (records) and columns (features) in each dataset.
* **Schema & Data Types:** Printed column names and inspected data types (`dtypes`) to catch unexpected formats (e.g., numeric columns read as strings, or dates stored as objects).
* **Missing Value Analysis:** Quantified `NULL` / `NaN` values per column across every dataset.
* **Duplicate Detection:** Checked for exact duplicate rows as well as duplicate primary business keys (such as repeated `customer_id` or `transaction_id`).
* **Invalid Value Identification:** Flagged logical errors in `sales_transactions.csv`, specifically negative or zero quantities, zero or negative unit prices, and invalid/excessive discount values.

### 3.3 Data Cleaning & Transformation (`clean_data.py`)
Based on the profiling findings, I implemented the following cleaning and transformation pipeline:

* **Removing Duplicate Customer Records:**  
  Identified duplicate `customer_id` entries using suitable business rules (such as retaining the most recent or most complete record) so that no important customer information was lost.
* **Handling Missing Customer & Product Information:**  
  Applied consistent rules to handle missing fields—such as imputing default placeholder values (e.g., `'Unknown'` for non-critical text attributes) or flagging/dropping incomplete records where essential identifiers were missing.
* **Email Address Validation:**  
  Validated customer email addresses using pattern matching (regex) to ensure proper email formatting (e.g., presence of `@` and valid domain structure) and flagged invalid entries.
* **Standardising City and State Names:**  
  Trimmed leading/trailing whitespace and standardised text casing (e.g., Title Case) and inconsistent abbreviations for city and state columns across `customers.csv` and `stores.csv` to ensure accurate regional reporting downstream.
* **Identifying Invalid Sales Transactions:**  
  Filtered out transactions containing invalid quantities ($\le 0$), invalid prices ($\le 0$), or erroneous discount amounts (e.g., negative discounts or discounts exceeding the gross line total) and separated rejected records for audit purposes.
* **Net Sales Calculation:**  
  For all valid sales transactions, computed the standardized financial measure using the formula:
  $$\text{Net Sales} = (\text{Quantity} \times \text{Unit Price}) - \text{Discount}$$

### 3.4 Exporting Cleaned Datasets
Saved the processed DataFrames separately into the `data/cleaned/` directory so Member 2 could directly ingest them into the MySQL database (`Retail_Sales_DWH`) without modifying the raw source files.

### 3.5 Data Exploration & Cleaning Report
Compiled a data profiling report documenting initial row counts, missing values discovered, duplicates removed, invalid transactions rejected, and final cleaned record counts to support data quality validation in later stages.

---

## 4. Deliverables & Repository Mapping

| Deliverable | Repository Path | Status |
| :--- | :--- | :--- |
| Python Exploration Script | `python/explore_data.py` | Completed |
| Python Cleaning Script | `python/clean_data.py` | Completed |
| Cleaned CSV Files | `data/cleaned/` | Completed |
| Data Profiling Report | `reports/data_quality_report.md` | Completed |
| Execution Screenshots | `screenshots/` | Completed |

---

## 5. Key Takeaways & Readiness for Evaluation
* Original datasets in `data/raw/` remain untouched to preserve data lineage.
* Cleaned datasets follow the agreed column names and data types required by Member 2 (`Dim_Customer`, `Dim_Product`, `Dim_Store`, `Fact_Sales`).
* Fully prepared to explain the duplicate resolution rules, invalid transaction filtering logic, email validation, and net sales transformation to the HCL evaluation team.
