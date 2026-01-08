1. Entity–Relationship Description
ENTITY: customers

Purpose:
Stores master information about customers registered on the FlexiMart platform.

Attributes:

customer_id (INT, PK): Surrogate primary key uniquely identifying each customer

first_name (VARCHAR): Customer’s first name

last_name (VARCHAR): Customer’s last name

email (VARCHAR, UNIQUE): Customer’s email address used for communication

phone (VARCHAR): Standardized contact number

city (VARCHAR): Customer’s city of residence

registration_date (DATE): Date when the customer registered

Relationships:

One customer can place many orders

Relationship type: 1 : M (customers → orders)

ENTITY: products

Purpose:
Stores information about products available for sale on FlexiMart.

Attributes:

product_id (INT, PK): Surrogate primary key uniquely identifying each product

product_name (VARCHAR): Name of the product

category (VARCHAR): Product category (e.g., Electronics, Fashion)

price (DECIMAL): Unit selling price of the product

stock_quantity (INT): Available inventory quantity

Relationships:

One product can appear in many order_items

Relationship type: 1 : M (products → order_items)

ENTITY: orders

Purpose:
Stores order-level transaction information placed by customers.

Attributes:

order_id (INT, PK): Surrogate primary key for each order

customer_id (INT, FK): References customers.customer_id

order_date (DATE): Date when the order was placed

total_amount (DECIMAL): Total monetary value of the order

status (VARCHAR): Current order status (e.g., Completed, Pending)

Relationships:

Each order belongs to one customer

One order can contain many order_items

ENTITY: order_items

Purpose:
Stores line-item details for each order.

Attributes:

order_item_id (INT, PK): Unique identifier for each order line item

order_id (INT, FK): References orders.order_id

product_id (INT, FK): References products.product_id

quantity (INT): Number of units ordered

unit_price (DECIMAL): Price per unit at time of purchase

subtotal (DECIMAL): Calculated as quantity × unit_price

Relationships:

Many order_items belong to one order

Many order_items reference one product

2. Normalization Explanation (3NF)

The FlexiMart database schema is designed in Third Normal Form (3NF) to ensure data integrity, eliminate redundancy, and prevent anomalies.

Functional Dependencies

In customers, customer_id → first_name, last_name, email, phone, city, registration_date

In products, product_id → product_name, category, price, stock_quantity

In orders, order_id → customer_id, order_date, total_amount, status

In order_items, order_item_id → order_id, product_id, quantity, unit_price, subtotal

Each table has a single primary key, and all non-key attributes are fully functionally dependent on that key.

Elimination of Partial and Transitive Dependencies

There are no partial dependencies because all tables use single-column primary keys

There are no transitive dependencies because non-key attributes do not depend on other non-key attributes

Avoidance of Anomalies

Insert Anomaly: New customers or products can be added independently without requiring orders

Update Anomaly: Product price or customer details are stored only once, ensuring consistency

Delete Anomaly: Deleting an order does not remove customer or product information

By separating customers, products, orders, and order_items into distinct tables and linking them using foreign keys, the schema achieves 3NF compliance and supports scalable transactional and analytical operations.

3. Sample Data Representation
customers
| customer_id | first_name | last_name | email                                                   | city      |
| ----------- | ---------- | --------- | ------------------------------------------------------- | --------- |
| 1           | Rahul      | Sharma    | [rahul.sharma@gmail.com](mailto:rahul.sharma@gmail.com) | Bangalore |
| 2           | Priya      | Patel     | [c002@fleximart.com](mailto:c002@fleximart.com)         | Mumbai    |

products
| product_id | product_name       | category    | price | stock_quantity |
| ---------- | ------------------ | ----------- | ----- | -------------- |
| 1          | Samsung Galaxy S21 | Electronics | 45999 | 150            |
| 2          | Nike Running Shoes | Fashion     | 3499  | 80             |

orders
| product_id | product_name       | category    | price | stock_quantity |
| ---------- | ------------------ | ----------- | ----- | -------------- |
| 1          | Samsung Galaxy S21 | Electronics | 45999 | 150            |
| 2          | Nike Running Shoes | Fashion     | 3499  | 80             |

order_items
| order_item_id | order_id | product_id | quantity | unit_price | subtotal |
| ------------- | -------- | ---------- | -------- | ---------- | -------- |
| 1             | 1        | 1          | 1        | 45999      | 45999    |
| 2             | 2        | 2          | 2        | 3499       | 6998     |
