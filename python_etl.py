import pandas as pd
import pyodbc

# ===============================
# 1. CONNECT TO SQL SERVER
# ===============================
conn = pyodbc.connect(
    "DRIVER={ODBC Driver 17 for SQL Server};"
    "SERVER=DESKTOP-A16U2LH\\SQLEXPRESS;"
    "DATABASE=olist_ecommerce;"
    "Trusted_Connection=yes;"
)
cursor = conn.cursor()

# ===============================
# 2. LOAD CSV FILES
# ===============================
customers = pd.read_csv("olist_customers_dataset.csv")
orders = pd.read_csv("olist_orders_dataset.csv")
order_items = pd.read_csv("olist_order_items_dataset.csv")
payments = pd.read_csv("olist_order_payments_dataset.csv")
category_map = pd.read_csv("product_category_name_translation.csv")

# ===============================
# 3. SELECT REQUIRED COLUMNS
# ===============================
customers = customers[
    ["customer_id", "customer_unique_id", "customer_city", "customer_state"]
]

orders = orders[
    ["order_id", "customer_id", "order_status",
     "order_purchase_timestamp", "order_delivered_customer_date"]
]

order_items = order_items[
    ["order_id", "product_id", "price", "freight_value"]
]

payments = payments[
    ["order_id", "payment_type", "payment_installments", "payment_value"]
]

category_map = category_map[
    ["product_category_name", "product_category_name_english"]
]

# ===============================
# 4. DATA CLEANING (CRITICAL FIX)
# ===============================
orders["order_purchase_timestamp"] = pd.to_datetime(
    orders["order_purchase_timestamp"], errors="coerce"
)

orders["order_delivered_customer_date"] = pd.to_datetime(
    orders["order_delivered_customer_date"], errors="coerce"
)

payments["payment_installments"] = payments["payment_installments"].fillna(0)

# ===============================
# 5. DROP TABLES (SAFE RERUN)
# ===============================
cursor.execute("DROP TABLE IF EXISTS customers")
cursor.execute("DROP TABLE IF EXISTS orders")
cursor.execute("DROP TABLE IF EXISTS order_items")
cursor.execute("DROP TABLE IF EXISTS order_payments")
cursor.execute("DROP TABLE IF EXISTS product_category_translation")
conn.commit()

# ===============================
# 6. CREATE TABLES (DATETIME2 FIX)
# ===============================
cursor.execute("""
CREATE TABLE customers (
    customer_id VARCHAR(50),
    customer_unique_id VARCHAR(50),
    customer_city VARCHAR(50),
    customer_state VARCHAR(10)
)
""")

cursor.execute("""
CREATE TABLE orders (
    order_id VARCHAR(50),
    customer_id VARCHAR(50),
    order_status VARCHAR(30),
    order_purchase_timestamp DATETIME2,
    order_delivered_customer_date DATETIME2
)
""")

cursor.execute("""
CREATE TABLE order_items (
    order_id VARCHAR(50),
    product_id VARCHAR(50),
    price FLOAT,
    freight_value FLOAT
)
""")

cursor.execute("""
CREATE TABLE order_payments (
    order_id VARCHAR(50),
    payment_type VARCHAR(30),
    payment_installments INT,
    payment_value FLOAT
)
""")

cursor.execute("""
CREATE TABLE product_category_translation (
    product_category_name VARCHAR(50),
    product_category_name_english VARCHAR(50)
)
""")

conn.commit()

# ===============================
# 7. INSERT FUNCTION
# ===============================
def insert_data(df, table):
    cols = ",".join(df.columns)
    placeholders = ",".join(["?"] * len(df.columns))
    sql = f"INSERT INTO {table} ({cols}) VALUES ({placeholders})"
    cursor.executemany(sql, df.where(pd.notnull(df), None).values.tolist())
    conn.commit()

# ===============================
# 8. LOAD DATA
# ===============================
print("Inserting customers:", customers.shape)
insert_data(customers, "customers")

print("Inserting orders:", orders.shape)
insert_data(orders, "orders")

print("Inserting order_items:", order_items.shape)
insert_data(order_items, "order_items")

print("Inserting payments:", payments.shape)
insert_data(payments, "order_payments")

print("Inserting category mapping:", category_map.shape)
insert_data(category_map, "product_category_translation")

conn.close()
print("✅ ETL Pipeline Completed Successfully")
