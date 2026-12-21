# Architecture Diagrams – Retail Sales Data Warehouse

This folder contains the architecture diagrams for the HCLTech Retail Sales Data Warehouse project.

## 1. Overall Architecture Diagram

**File:** `architecture_diagram.png`

This diagram represents the complete project workflow, from raw CSV datasets to business insights.

It illustrates:
- Source datasets (customers, products, stores, and sales transactions).
- Data exploration and cleaning using Python and Pandas.
- Cleaned CSV files.
- MySQL Data Warehouse implementation.
- Star Schema design.
- SQL business analysis and data validation.
- Power BI dashboard and business insights.

## 2. Star Schema Diagram

**File:** `star_schema_diagram.png`

This diagram represents the database design of the Retail Sales Data Warehouse.

It contains one central fact table and four dimension tables:

- `Fact_Sales` – Stores sales transaction measures and foreign keys.
- `Dim_Customer` – Stores customer information.
- `Dim_Product` – Stores product information.
- `Dim_Store` – Stores store information.
- `Dim_Date` – Stores calendar and date-related information.

The fact table is connected to the four dimension tables through primary key and foreign key relationships.

**Fact Table Grain:** One record per product line in a sales transaction.

## Purpose

These diagrams help explain the overall data flow, database structure, table relationships, and data warehouse design used in the project.
