# FlexiMart – Part 1: Database Design and ETL Pipeline

## Course
**Data for Artificial Intelligence**  
Module 2 – Assignment: AI Data Architecture Design and Implementation

---

## 📘 Part 1 Overview

Part 1 of this assignment focuses on building a **complete ETL (Extract, Transform, Load) pipeline** for FlexiMart, an e-commerce company.  
The objective is to take **raw CSV files with data quality issues**, clean and transform the data using Python, and load it into a **relational database** using a predefined schema.

This part also includes **database documentation** and **SQL-based business analysis queries**.

---

## 📂 Input Data

The following raw CSV files are provided:

- **customers_raw.csv**  
  Issues: Missing emails, inconsistent phone formats, duplicate records  

- **products_raw.csv**  
  Issues: Missing prices, inconsistent category names, null stock values  

- **sales_raw.csv**  
  Issues: Date format inconsistencies, missing customer/product IDs, duplicate transactions  

---

## ⚙️ Task 1.1: ETL Pipeline Implementation

The ETL pipeline is implemented in **`etl_pipeline.py`**.

### Extract
- Reads all three CSV files using Python and pandas

### Transform
- Removes duplicate records
- Handles missing values using appropriate strategies (drop, fill, default)
- Standardizes phone numbers to `+91-XXXXXXXXXX`
- Standardizes product category names
- Converts all date fields to `YYYY-MM-DD` format
- Splits sales data into `orders` and `order_items`

### Load
- Loads cleaned data into a MySQL/PostgreSQL database
- Uses the **exact schema provided in the assignment**
- Maintains primary key and foreign key relationships

---

## 🗄️ Task 1.2: Database Schema Documentation

The file **`schema_documentation.md`** contains:

- Entity descriptions for all four tables:
  - customers
  - products
  - orders
  - order_items
- Explanation of table relationships
- Normalization justification (3NF)
- Sample data representation for each table

---

## 📊 Task 1.3: Business Query Implementation

The file **`business_queries.sql`** includes SQL queries to answer key business questions such as:

- Customer purchase history
- Product category sales analysis
- Monthly sales trends with cumulative revenue

All queries use proper joins, aggregations, and filtering as specified in the assignment.

---

## 📄 Data Quality Report

The file **`data_quality_report.txt`** summarizes:
- Number of records processed per file
- Number of duplicate records removed
- Number of missing values handled
- Number of records successfully loaded into the database

---

## ✅ Outcome

At the end of Part 1:
- Raw data is cleaned and standardized
- Data is stored in a normalized relational database
- The database is ready for analytics and reporting
- All requirements for Part 1 are fully satisfied

---
_Last updated as part of final ETL review._
