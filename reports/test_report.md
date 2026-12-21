# TESTING REPORT
## Retail Sales Data Warehouse Development

**Programme:** HCLTech Model Hackathon  
**Project:** Retail Sales Data Warehouse Development  
**Date:** 21 December 2026  
**Testing Status:** Completed  
**Overall Result:** Passed

### Team Members
1. Kuram Poojitha
2. Twinkle Meska
3. Kaviya M
4. C Trisha

---

## 1. Introduction

This testing report presents the testing activities performed for the Retail Sales Data Warehouse project. Testing was carried out to verify the functionality, accuracy, consistency, and reliability of the complete data pipeline, from raw dataset processing to business intelligence reporting.

## 2. Testing Objectives

- Verify the availability and structure of source datasets.
- Validate Python data exploration and cleaning.
- Verify MySQL database and Star Schema implementation.
- Validate successful loading of cleaned datasets.
- Verify primary and foreign key relationships.
- Validate SQL queries and business calculations.
- Verify Power BI dashboard data and visualizations.

## 3. Testing Scope

The testing covered the following project components:

1. Source CSV datasets.
2. Python data exploration and cleaning.
3. MySQL database and Star Schema.
4. SQL data validation.
5. SQL business analysis.
6. Power BI dashboard.

## 4. Test Cases and Results

| Test ID | Module | Test Description | Expected Result | Status |
|---|---|---|---|---|
| TC01 | Dataset | Verify source CSV files | Required datasets available | PASS |
| TC02 | Python | Identify missing values | Missing values checked and handled | PASS |
| TC03 | Python | Identify duplicate records | Duplicate records checked and handled | PASS |
| TC04 | Python | Generate cleaned datasets | Cleaned CSV files generated | PASS |
| TC05 | MySQL | Create database | Database created successfully | PASS |
| TC06 | MySQL | Create dimension and fact tables | Tables created successfully | PASS |
| TC07 | MySQL | Load cleaned datasets | Data loaded successfully | PASS |
| TC08 | SQL | Validate primary and foreign keys | Relationships validated | PASS |
| TC09 | SQL | Validate sales calculations | Calculations verified | PASS |
| TC10 | SQL | Execute business analysis queries | Business results generated | PASS |
| TC11 | Power BI | Connect to MySQL database | Database connection successful | PASS |
| TC12 | Power BI | Validate dashboard visuals | Dashboard visuals verified | PASS |

## 5. Testing Methodology

### 5.1 Dataset Testing
- Verified the availability of source CSV datasets.
- Checked dataset structure and column names.
- Examined missing and duplicate records.

### 5.2 Python Testing
- Executed data exploration and cleaning scripts.
- Checked data quality and consistency.
- Verified the generated cleaned datasets.

### 5.3 MySQL Testing
- Verified database creation.
- Verified dimension and fact table creation.
- Checked primary key and foreign key relationships.
- Validated the loaded warehouse records.

### 5.4 SQL Testing
- Executed data validation queries.
- Checked data integrity and relationships.
- Verified sales calculations.
- Executed business analysis queries.

### 5.5 Power BI Testing
- Verified the MySQL data connection.
- Checked dashboard KPIs and charts.
- Reviewed filters and business performance visualizations.

## 6. Test Execution Summary

| Test Metric | Result |
|---|---:|
| Total Test Cases | 12 |
| Passed | 12 |
| Failed | 0 |
| Pending | 0 |
| Success Rate | 100% |

## 7. Testing Evidence

The following evidence supports the testing activities:

1. Python data exploration and cleaning outputs.
2. Cleaned CSV datasets.
3. MySQL database and table creation.
4. Data loading results.
5. SQL validation query outputs.
6. SQL business analysis results.
7. Power BI dashboard screenshots.

Supporting screenshots are maintained in the project's `screenshots/` folder.

## 8. Conclusion

The Retail Sales Data Warehouse project successfully completed its defined testing activities. The testing covered dataset processing, Python data cleaning, MySQL warehouse implementation, SQL validation and business analysis, and Power BI dashboard verification.

The results indicate that all 12 defined test cases passed, with no failed or pending test cases.

**Final Testing Result: PASS**
