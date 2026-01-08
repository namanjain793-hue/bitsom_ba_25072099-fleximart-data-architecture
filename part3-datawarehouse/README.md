# Part 3: Data Warehouse and Analytics

## Overview

This part of the project focuses on building a data warehouse for FlexiMart to analyze historical sales data. A star schema is designed and implemented to support analytical workloads, followed by OLAP queries to extract business insights. The data warehouse enables efficient drill-down, roll-up, and segmentation analysis for decision-makers.

---

## Objectives

- Design a star schema suitable for retail sales analysis
- Implement dimension and fact tables using SQL
- Populate the data warehouse with realistic sample data
- Perform OLAP analytics to support business decision-making

---

## Files Description

| File Name | Description |
|----------|-------------|
| `star_schema_design.md` | Documentation of the star schema design, including fact and dimension tables, design decisions, and sample data flow |
| `warehouse_schema.sql` | SQL script to create dimension and fact tables in the data warehouse |
| `warehouse_data.sql` | SQL script containing INSERT statements to populate dimension and fact tables with sample data |
| `analytics_queries.sql` | OLAP queries for time-based analysis, product performance, and customer segmentation |

---

## Star Schema Summary

- **Fact Table:** `fact_sales`  
  - Grain: One row per product per order line item  
  - Measures: quantity_sold, unit_price, discount_amount, total_amount  

- **Dimensions:**
  - `dim_date` – Time-based analysis (day, month, quarter, year)
  - `dim_product` – Product and category-level analysis
  - `dim_customer` – Customer and segmentation analysis

---

## Analytics Performed

1. **Monthly Sales Drill-Down**  
   Analyzes sales from yearly to quarterly and monthly levels using the date dimension.

2. **Product Performance Analysis**  
   Identifies top-performing products by revenue and calculates their contribution to total sales.

3. **Customer Segmentation Analysis**  
   Segments customers into High, Medium, and Low value groups based on total spending.

---

## How to Run

Execute the scripts in the following order:

```bash
mysql -u root -p fleximart_dw < warehouse_schema.sql
mysql -u root -p fleximart_dw < warehouse_data.sql
mysql -u root -p fleximart_dw < analytics_queries.sql

_Data warehouse implementation reviewed and verified._
