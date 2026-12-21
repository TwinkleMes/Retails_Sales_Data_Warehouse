# DATA QUALITY REPORT
## Retail Sales Data Warehouse Development

### 1. Introduction

Data quality is an important part of the Retail Sales Data Warehouse project. Before loading the data into the warehouse, the source datasets must be examined, cleaned, standardized, and validated.

The purpose of this report is to document the data quality checks, cleaning techniques, validation rules, and data preparation process used in the project.

### 2. Dataset Overview

The project uses four source datasets:

| Dataset | Description | Source Records |
|---|---|---:|
| customers.csv | Customer information | 10,000 |
| products.csv | Product information | 520 |
| stores.csv | Store information | 5 |
| sales_transactions.csv | Retail sales transaction details | 101,503 |

**Total source records: 112,028**

### 3. Objectives of Data Quality

The main objectives are:

- Identify missing and null values.
- Detect duplicate records.
- Validate customer information.
- Identify invalid product and store references.
- Validate quantities, prices, and discounts.
- Standardize inconsistent text values.
- Validate transaction dates.
- Ensure consistency before database loading.

### 4. Data Quality Checks

#### 4.1 Missing Value Detection

Missing values are examined across all four datasets.

The following fields require particular attention:

- Customer identifiers
- Product identifiers
- Store identifiers
- Transaction identifiers
- Transaction dates
- Quantities
- Unit prices

Missing values are handled according to the business meaning of each column. Records that cannot be reliably corrected are separated for investigation.

#### 4.2 Duplicate Record Detection

Duplicate records are identified using the appropriate business identifiers.

Examples:

- Duplicate customer records.
- Duplicate product identifiers.
- Duplicate store identifiers.
- Repeated transaction line records.

Duplicate transaction lines are investigated before removal to avoid deleting legitimate sales.

#### 4.3 Customer Data Validation

Customer information is checked for:

- Valid customer identifiers.
- Correct email address format.
- Missing customer names.
- Inconsistent city and state names.
- Valid registration dates.

Text fields are standardized to maintain consistency.

#### 4.4 Product Data Validation

Product information is checked for:

- Valid product identifiers.
- Missing product names.
- Missing product categories.
- Negative or invalid unit prices.
- Inconsistent product descriptions.

#### 4.5 Store Data Validation

Store information is checked for:

- Valid store identifiers.
- Missing store names.
- Inconsistent city and state names.
- Missing store details.

#### 4.6 Sales Transaction Validation

Sales transaction data is checked for:

- Valid transaction identifiers.
- Valid customer, product, and store references.
- Valid transaction dates.
- Positive quantities.
- Non-negative unit prices.
- Valid discount values.

### 5. Data Cleaning Techniques

The following cleaning techniques are applied:

1. Handle missing values based on column requirements.
2. Remove or investigate duplicate records.
3. Standardize text values by removing unwanted spaces.
4. Normalize city and state names.
5. Validate email addresses.
6. Convert date fields into consistent date formats.
7. Validate numeric columns.
8. Identify invalid sales records.
9. Separate rejected records for further investigation.

### 6. Business Calculation

Net Sales is calculated using the following formula:

**Net Sales = (Quantity × Unit Price) − Discount**

Example:

- Quantity = 2
- Unit Price = ₹1,000
- Discount = ₹100

Net Sales = (2 × 1,000) − 100

Net Sales = ₹1,900

This calculation ensures consistent revenue measurement throughout the warehouse.

### 7. Referential Integrity Checks

Referential integrity ensures that sales transactions reference valid records in the dimension tables.

The following relationships are validated:

- Sales to Customers.
- Sales to Products.
- Sales to Stores.
- Sales to Dates.

Invalid references are identified before the fact table is populated.

### 8. Data Validation Rules

| Validation | Expected Condition |
|---|---|
| Customer ID | Valid and consistent |
| Product ID | Valid and consistent |
| Store ID | Valid and consistent |
| Transaction ID | Not missing |
| Quantity | Greater than zero |
| Unit Price | Non-negative |
| Discount | Non-negative and within the applicable sales amount |
| Transaction Date | Valid date |
| Foreign Keys | Must reference valid dimension records |
| Net Sales | Must follow the defined calculation |

### 9. Data Quality Outcome

The cleaning and validation process is designed to produce:

- Consistent customer records.
- Valid product information.
- Standardized store information.
- Reliable sales transaction records.
- Valid relationships between datasets.
- Accurate sales calculations.
- Clean datasets suitable for warehouse loading.

### 10. Conclusion

Data quality checks help improve the accuracy, consistency, and reliability of the Retail Sales Data Warehouse.

By applying validation, standardization, duplicate detection, and data cleaning techniques, the project establishes a reliable foundation for SQL analysis and business reporting.

The cleaned datasets serve as the input for the MySQL Data Warehouse.