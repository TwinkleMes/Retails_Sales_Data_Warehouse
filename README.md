# Retail Sales Data Warehouse Development

## 1. Project Overview

The Retail Sales Data Warehouse is an end-to-end data engineering project developed as part of the HCLTech Day 1 Model Hackathon.

The project transforms raw retail sales datasets into a structured data warehouse using Python, Pandas, MySQL, SQL, and Power BI/Excel.

The solution supports sales reporting, data validation, business analysis, and informed decision-making.

## 2. Project Objectives

- Explore and understand raw retail datasets.
- Clean and prepare data using Python and Pandas.
- Design and implement a MySQL Data Warehouse.
- Build a Star Schema with fact and dimension tables.
- Perform SQL-based data validation and business analysis.
- Develop an interactive dashboard.
- Generate meaningful business insights.

## 3. Technology Stack

| Technology | Purpose |
|---|---|
| Python | Data processing |
| Pandas | Data exploration and cleaning |
| NumPy | Numerical operations |
| MySQL | Data warehouse storage |
| SQL | Data loading, validation, and analysis |
| Power BI / Excel | Dashboard and visualization |
| Git and GitHub | Version control and collaboration |

## 4. Source Datasets

The project uses four raw CSV datasets:

| Dataset | Records |
|---|---:|
| customers.csv | 10,000 |
| products.csv | 520 |
| stores.csv | 5 |
| sales_transactions.csv | 101,503 |
| **Total** | **112,028** |

Raw datasets are preserved separately from cleaned datasets.

## 5. Project Architecture

The project follows this workflow:

1. Raw CSV datasets are collected.
2. Python and Pandas are used for data exploration and cleaning.
3. Cleaned CSV files are prepared.
4. Data is loaded into the MySQL Data Warehouse.
5. A Star Schema organizes sales information.
6. SQL queries perform data validation and business analysis.
7. Power BI/Excel presents the results through a dashboard.
8. Business insights support decision-making.

Refer to the `architecture/` folder for the architecture diagrams.

## 6. Data Warehouse Design

**Database Name:** `Retail_Sales_DWH`

The warehouse follows a Star Schema.

### Fact Table
- Fact_Sales

### Dimension Tables
- Dim_Customer
- Dim_Product
- Dim_Store
- Dim_Date

**Fact Table Grain:** One record per product line within a sales transaction.

**Net Sales Formula:**

Net Sales = (Quantity × Unit Price) − Discount

Refer to `docs/data_dictionary.md` for table and column descriptions.

## 7. Team Responsibilities

| Member | Name | Responsibility |
|---|---|---|
| Member 1 | Kuram Poojitha | Python Data Exploration and Cleaning |
| Member 2 | Twinkle Meska | Data Warehouse Design and MySQL |
| Member 3 | Kaviya M | SQL Business Analysis and Data Validation |
| Member 4 | C Trisha | Power BI/Excel Dashboard and Project Integration |

All team members contribute to testing, documentation, GitHub collaboration, and the final project demonstration.

## 8. Repository Structure

```text
Retail_Sales_Data_Warehouse/
│
├── data/
│   ├── raw/
│   └── cleaned/
│
├── python/
│   ├── explore_data.py
│   └── clean_data.py
│
├── sql/
│   ├── 01_create_database.sql
│   ├── 02_create_tables.sql
│   ├── 03_load_data.sql
│   ├── 04_validation.sql
│   └── 05_business_analysis.sql
│
├── dashboard/
│
├── reports/
│
├── architecture/
│   ├── architecture_diagram.png
│   ├── star_schema_diagram.png
│   └── README.md
│
├── docs/
│   └── data_dictionary.md
│
├── screenshots/
│
├── requirements.txt
├── .gitignore
└── README.md
```

## 9. Installation

Install the required Python dependencies:

```bash
pip install -r requirements.txt
```

MySQL Workbench is used to create and manage the database.

## 10. Execution Workflow

1. Explore the raw datasets using `explore_data.py`.
2. Clean the datasets using `clean_data.py`.
3. Create the database using `01_create_database.sql`.
4. Create the tables using `02_create_tables.sql`.
5. Load the cleaned datasets using `03_load_data.sql`.
6. Execute `04_validation.sql` to validate the data.
7. Execute `05_business_analysis.sql` to generate business insights.
8. Connect the warehouse to Power BI/Excel for dashboard development.

Execute the SQL scripts in the correct order after verifying their prerequisites.

## 11. Project Deliverables

- Python data exploration and cleaning scripts.
- Cleaned datasets.
- MySQL database and Star Schema.
- SQL data loading and analysis scripts.
- Data dictionary.
- Architecture diagrams.
- Data quality and project reports.
- Power BI/Excel dashboard.
- Individual contribution documentation.
- Screenshots and GitHub repository.

## 12. Expected Outcome

The project aims to deliver a structured Retail Sales Data Warehouse that supports reliable sales analysis, customer and product performance evaluation, store comparisons, and time-based business reporting.
