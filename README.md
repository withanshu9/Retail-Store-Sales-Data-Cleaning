# Retail Store Sales – Data Cleaning with MySQL

## Project Overview
This project focuses on cleaning and validating a retail store sales dataset using MySQL. The objective was to improve data quality, handle missing values, standardize data types, and validate the consistency of records before performing exploratory data analysis (EDA).

## Dataset Overview
- **Dataset:** Retail Store Sales
- **Total Records:** 12,575
- **Columns:** 11
- **Database:** MySQL
- **Tool:** MySQL Workbench

## Data Cleaning Process

The project followed a structured data-cleaning workflow:

1. **Database and Staging Setup** – Created a staging table to preserve the original raw data.
2. **Missing Value Analysis** – Identified missing values across relevant columns.
3. **Missing Value Handling** – Converted blank strings into SQL NULL values while preserving unknown information.
4. **Duplicate Checks** – Checked for duplicate transaction IDs and completely duplicated records.
5. **Text Standardization** – Reviewed category names, payment methods, locations, and item values for inconsistencies.
6. **Data Type Conversion** – Converted columns into appropriate data types, including VARCHAR, DECIMAL, INT, DATE, and BOOLEAN.
7. **Data Validation** – Checked business rules, numerical values, and relationships between records.

## Key Findings

- Identified missing values in five columns:
  - Item: 1,213
  - Price_Per_Unit: 609
  - Quantity: 604
  - Total_Spent: 604
  - Discount_Applied: 4,199
- Converted blank strings into SQL NULL values.
- Used a separate staging table to preserve the original raw dataset during cleaning.
- Found no duplicate transaction IDs or completely duplicated records.
- Preserved missing discount information as NULL rather than assuming it was FALSE.
- Confirmed that total spending matched price per unit multiplied by quantity wherever all required values were available.
- Verified that each item was associated with a consistent category and price.
- Preserved all 12,575 records during cleaning.

## Repository Structure


## Repository Structure

```text
Retail-Store-Sales-Data-Cleaning/
│
├── Datasets/
│   └── retail_store_sales.csv
│
├── sql/
│   ├── 01_database_setup.sql
│   ├── 02_missing_value_analysis.sql
│   ├── 03_missing_value_handling.sql
│   ├── 04_duplicate_checks.sql
│   ├── 05_text_standardization.sql
│   ├── 06_data_type_conversion.sql
│   ├── 07_data_validation.sql
│   └── retail_sales_data_cleaning_master.sql
│
└── README.md

```

## Skills Demonstrated

- MySQL
- SQL Data Cleaning
- Data Profiling
- NULL Handling
- Duplicate Detection
- Data Type Conversion
- Data Validation
- Relational Database Concepts

## Project Status

- **Data Cleaning:** Completed
- **Exploratory Data Analysis (EDA):** Upcoming
