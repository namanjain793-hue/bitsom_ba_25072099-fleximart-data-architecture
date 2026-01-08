Section 1: Schema Overview
FACT TABLE: fact_sales

Grain
One row per product per order line item.

Business Process
Sales transactions captured at the time of purchase.

Measures (Numeric Facts)

quantity_sold: Number of units sold for a product in an order

unit_price: Price per unit at the time of sale

discount_amount: Discount applied to the order line

total_amount: Final transaction value
(quantity_sold × unit_price − discount_amount)

Foreign Keys

date_key → dim_date

product_key → dim_product

customer_key → dim_customer

DIMENSION TABLE: dim_date

Purpose
Supports time-based analysis such as daily, monthly, quarterly, and yearly trends.

Type
Conformed dimension (shared across multiple fact tables if required).

Attributes

date_key (PK): Surrogate key in YYYYMMDD format

full_date: Actual calendar date

day_of_week: Monday, Tuesday, etc.

month: Numeric value (1–12)

month_name: January, February, etc.

quarter: Q1, Q2, Q3, Q4

year: Calendar year

is_weekend: Boolean flag (true/false)

DIMENSION TABLE: dim_product

Purpose
Provides descriptive information about products for category-wise and brand-wise analysis.

Attributes

product_key (PK): Surrogate key

product_id: Business/natural product identifier

product_name: Name of the product

category: Product category (e.g., Electronics, Apparel)

brand: Brand name

supplier: Supplier name

is_active: Indicates whether the product is currently sold

DIMENSION TABLE: dim_customer

Purpose
Enables customer segmentation and behavioral analysis.

Attributes

customer_key (PK): Surrogate key

customer_id: Business/natural customer identifier

customer_name: Full name of customer

email: Email address

city: Customer city

state: Customer state

country: Customer country

customer_segment: Retail, Wholesale, Corporate, etc.


Section 2: Design Decisions

The chosen granularity—one row per product per order line item—captures the most detailed level of transactional data. This allows FlexiMart to perform precise analysis such as product-level sales trends, discount impact, and customer purchasing behavior without losing detail. Aggregations can always be derived later, but lost granularity cannot be recovered.

Surrogate keys are used instead of natural keys to ensure consistency and performance. Natural keys may change over time (e.g., customer email or product codes), whereas surrogate keys remain stable and simplify joins across large tables. They also improve query performance in analytical workloads.

This star schema supports drill-down and roll-up operations efficiently. Analysts can roll up sales from daily to monthly or yearly levels using the date dimension, or drill down from category-level sales to individual products. The denormalized dimension structure minimizes joins and enables fast, intuitive analytical queries.


Section 3: Sample Data Flow
Source Transaction

Order Number: 101

Customer: John Doe

Product: Laptop

Quantity: 2

Unit Price: ₹50,000

Order Date: 15-Jan-2024

fact sales

{
  "date_key": 20240115,
  "product_key": 5,
  "customer_key": 12,
  "quantity_sold": 2,
  "unit_price": 50000,
  "discount_amount": 0,
  "total_amount": 100000
}

dim_date

{
  "date_key": 20240115,
  "full_date": "2024-01-15",
  "day_of_week": "Monday",
  "month": 1,
  "month_name": "January",
  "quarter": "Q1",
  "year": 2024,
  "is_weekend": false
}

dim_product

{
  "product_key": 5,
  "product_name": "Laptop",
  "category": "Electronics",
  "brand": "Dell"
}

dim_product

{
  "customer_key": 12,
  "customer_name": "John Doe",
  "city": "Mumbai",
  "country": "India"
}
