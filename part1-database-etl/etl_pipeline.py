# -*- coding: utf-8 -*-
"""
Created on Sat Dec 27 14:15:46 2025

@author: DELL
"""
import pandas as pd
import psycopg2

# ===============================
# 1. LOAD CSV FILES
# ===============================
customers = pd.read_csv("customers_raw.csv")
products = pd.read_csv("products_raw.csv")
sales = pd.read_csv("sales_raw.csv")

print("CSV files loaded")

# ===============================
# 2. CLEAN CUSTOMERS
# ===============================
customers = customers.drop_duplicates(subset=["customer_id"])

def fix_email(row):
    if pd.isna(row["email"]) or str(row["email"]).strip().lower() == "nan":
        return f"{row['customer_id'].lower()}@fleximart.com"
    return row["email"]

customers["email"] = customers.apply(fix_email, axis=1)

customers["phone"] = customers["phone"].apply(
    lambda x: None if pd.isna(x) else "+91-" + "".join(filter(str.isdigit, str(x)))[-10:]
)

customers["registration_date"] = pd.to_datetime(
    customers["registration_date"], dayfirst=True, errors="coerce"
).dt.date

print("Customers cleaned")

# ===============================
# 3. CLEAN SALES
# ===============================
sales["transaction_date"] = pd.to_datetime(
    sales["transaction_date"], dayfirst=True, errors="coerce"
).dt.date

sales["quantity"] = pd.to_numeric(sales["quantity"], errors="coerce")
sales["unit_price"] = pd.to_numeric(sales["unit_price"], errors="coerce")

sales = sales.dropna(
    subset=["transaction_date", "customer_id", "product_id", "quantity", "unit_price"]
)

print("Sales cleaned")

# ===============================
# 4. CLEAN PRODUCTS
# ===============================
products = products.drop_duplicates(subset=["product_id"])
products["category"] = products["category"].astype(str).str.strip().str.title()
products["price"] = pd.to_numeric(products["price"], errors="coerce")
products["stock_quantity"] = pd.to_numeric(products["stock_quantity"], errors="coerce").fillna(0).astype(int)

# 🔑 DERIVE MISSING PRODUCT PRICES FROM SALES
price_from_sales = (
    sales.groupby("product_id")["unit_price"]
    .mean()
    .reset_index()
    .rename(columns={"unit_price": "price_from_sales"})
)

products = products.merge(price_from_sales, on="product_id", how="left")
products["price"] = products["price"].fillna(products["price_from_sales"])
products.drop(columns=["price_from_sales"], inplace=True)

print("Products cleaned (prices derived from sales)")

# ===============================
# 5. CONNECT TO POSTGRES
# ===============================
conn = psycopg2.connect(
    host="localhost",
    database="fleximart",
    user="postgres",
    password="1234"
)
cursor = conn.cursor()

print("Connected to PostgreSQL")

# ===============================
# 6. TRUNCATE TABLES
# ===============================
cursor.execute("""
TRUNCATE TABLE order_items, orders, customers, products
RESTART IDENTITY CASCADE;
""")
conn.commit()

print("Tables truncated")

# ===============================
# 7. INSERT PRODUCTS
# ===============================
for _, row in products.iterrows():
    cursor.execute(
        """
        INSERT INTO products (product_name, category, price, stock_quantity)
        VALUES (%s, %s, %s, %s)
        """,
        (row["product_name"], row["category"], row["price"], row["stock_quantity"])
    )

conn.commit()
print("Products inserted")

# ===============================
# 8. INSERT CUSTOMERS
# ===============================
for _, row in customers.iterrows():
    cursor.execute(
        """
        INSERT INTO customers
        (first_name, last_name, email, phone, city, registration_date)
        VALUES (%s, %s, %s, %s, %s, %s)
        """,
        (
            row["first_name"],
            row["last_name"],
            row["email"],
            row["phone"],
            row["city"],
            None if pd.isna(row["registration_date"]) else row["registration_date"]
        )
    )

conn.commit()
print("Customers inserted")

# ===============================
# 9. BUILD ID MAPS
# ===============================
cursor.execute("SELECT customer_id, email FROM customers")
customer_map = {email: cid for cid, email in cursor.fetchall()}

cursor.execute("SELECT product_id, product_name FROM products")
product_map = {name: pid for pid, name in cursor.fetchall()}

csv_customer_map = dict(zip(customers["customer_id"], customers["email"]))
csv_product_map = dict(zip(products["product_id"], products["product_name"]))

print("ID mappings ready")

# ===============================
# 10. INSERT ORDERS
# ===============================
order_id_map = {}

for idx, row in sales.iterrows():
    db_customer_id = customer_map[csv_customer_map[row["customer_id"]]]
    total_amount = row["quantity"] * row["unit_price"]

    cursor.execute(
        """
        INSERT INTO orders (customer_id, order_date, total_amount, status)
        VALUES (%s, %s, %s, %s)
        RETURNING order_id
        """,
        (db_customer_id, row["transaction_date"], total_amount, row["status"])
    )

    order_id_map[idx] = cursor.fetchone()[0]

conn.commit()
print("Orders inserted")

# ===============================
# 11. INSERT ORDER ITEMS
# ===============================
for idx, row in sales.iterrows():
    db_product_id = product_map[csv_product_map[row["product_id"]]]
    subtotal = row["quantity"] * row["unit_price"]

    cursor.execute(
        """
        INSERT INTO order_items
        (order_id, product_id, quantity, unit_price, subtotal)
        VALUES (%s, %s, %s, %s, %s)
        """,
        (
            order_id_map[idx],
            db_product_id,
            int(row["quantity"]),
            float(row["unit_price"]),
            float(subtotal)
        )
    )

conn.commit()
print("Order items inserted")

# ===============================
# 12. CLOSE CONNECTION
# ===============================
cursor.close()
conn.close()

print("ETL PIPELINE COMPLETED SUCCESSFULLY")
















