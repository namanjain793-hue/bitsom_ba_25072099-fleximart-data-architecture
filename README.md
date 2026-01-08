# FlexiMart Data Architecture Project

**Student Name:** Naman Jain  
**Student ID:** [bitsom_ba_25072099]  
**Email:** [naman.jain793@gmail.com]  
**Date:** [08.01.2026]

---

## Project Overview

The FlexiMart Data Architecture Project demonstrates the design and implementation of a complete data engineering solution for a retail business. The project covers transactional database design, ETL pipeline development, NoSQL data modeling, and data warehouse creation using a star schema. It enables efficient storage, processing, and analytical reporting of sales data to support business decision-making.

---

## Repository Structure

├── part1-database-etl/
│   ├── etl_pipeline.py
│   ├── schema_documentation.md
│   ├── business_queries.sql
│   └── data_quality_report.txt
├── part2-nosql/
│   ├── nosql_analysis.md
│   ├── mongodb_operations.js
│   └── products_catalog.json
├── part3-datawarehouse/
│   ├── star_schema_design.md
│   ├── warehouse_schema.sql
│   ├── warehouse_data.sql
│   └── analytics_queries.sql
└── README.md

## Technologies Used

- Python 3.x, pandas, mysql-connector-python
- MySQL 8.0 / PostgreSQL 14
- MongoDB 6.0

## Setup Instructions

### Database Setup

```bash
# Create databases
mysql -u root -p -e "CREATE DATABASE fleximart;"
mysql -u root -p -e "CREATE DATABASE fleximart_dw;"

# Run Part 1 - ETL Pipeline
python part1-database-etl/etl_pipeline.py

# Run Part 1 - Business Queries
mysql -u root -p fleximart < part1-database-etl/business_queries.sql

# Run Part 3 - Data Warehouse
mysql -u root -p fleximart_dw < part3-datawarehouse/warehouse_schema.sql
mysql -u root -p fleximart_dw < part3-datawarehouse/warehouse_data.sql
mysql -u root -p fleximart_dw < part3-datawarehouse/analytics_queries.sql


### MongoDB Setup

mongosh < part2-nosql/mongodb_operations.js

## Key Learnings

This project provided hands-on experience with designing scalable data architectures and integrating multiple data storage technologies. I learned how to build ETL pipelines, model data using a star schema, and write OLAP queries for analytical insights. The project also strengthened my understanding of data consistency, referential integrity, and performance optimization in analytical systems.

## Challenges Faced

Choosing the correct granularity for the fact table
This was resolved by analyzing the business process and selecting transaction-level grain to support detailed analytics.

Ensuring data integrity across multiple systems
Addressed by enforcing foreign key constraints and validating dimension data before loading fact tables.