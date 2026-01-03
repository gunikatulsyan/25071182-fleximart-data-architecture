import pandas as pd
from pathlib import Path
import mysql.connector
import re
from dateutil import parser


DATA_DIR = Path("../data")

def reset_tables():
    conn = get_connection()
    cursor = conn.cursor()

    cursor.execute("SET FOREIGN_KEY_CHECKS = 0;")
    cursor.execute("TRUNCATE TABLE order_items;")
    cursor.execute("TRUNCATE TABLE orders;")
    cursor.execute("TRUNCATE TABLE products;")
    cursor.execute("TRUNCATE TABLE customers;")
    cursor.execute("SET FOREIGN_KEY_CHECKS = 1;")

    conn.commit()
    cursor.close()
    conn.close()


def extract():
    customers = pd.read_csv(DATA_DIR / "customers_raw.csv")
    products = pd.read_csv(DATA_DIR / "products_raw.csv")
    sales = pd.read_csv(DATA_DIR / "sales_raw.csv")

    print("Customers raw:", customers.shape)
    print("Products raw:", products.shape)
    print("Sales raw:", sales.shape)

    return customers, products, sales




def get_connection():
    return mysql.connector.connect(
        host="localhost",
        user="root",
        password="Test1234",
        database="fleximart"
    )
def clean_customers(df):
    original_count=len(df)
    df=df.dropna(subset=["email"])
    df=df.drop_duplicates(subset=["email"])
    def format_phone(phone):
        if pd.isna(phone):
            return None
        digits = re.sub(r"\D", "", phone)
        if digits.startswith("91"):
            digits = digits[2:]
        if digits.startswith("0"):
            digits = digits[1:]
        return f"+91-{digits}" if len(digits) == 10 else None
    df["phone"] = df["phone"].apply(format_phone)
    df["city"] = df["city"].str.strip().str.title()
    df["registration_date"] = df["registration_date"].apply(
        lambda x: parser.parse(x).date()
    )
    cleaned_count=len(df)
    return df, original_count, cleaned_count   
def insert_customers(df):
    conn = get_connection()
    cursor = conn.cursor()

    insert_query = """
    INSERT INTO customers (first_name, last_name, email, phone, city, registration_date)
    VALUES (%s, %s, %s, %s, %s, %s)
    """

    for _, row in df.iterrows():
        cursor.execute(insert_query, (
            row["first_name"],
            row["last_name"],
            row["email"],
            row["phone"],
            row["city"],
            row["registration_date"]
        ))

    conn.commit()
    cursor.close()
    conn.close()

def clean_products(df):
    original_count = len(df)
    df["product_name"] = df["product_name"].astype(str).str.strip()
    df["category"] = df["category"].astype(str).str.strip().str.title()
    df["price"] = df["price"].astype(float)
    df["price"] = df.groupby("category")["price"].transform(
        lambda x: x.fillna(x.mean())
    )
    df["stock_quantity"] = df["stock_quantity"].fillna(0).astype(int)

    cleaned_count = len(df)

    return df, original_count, cleaned_count
def insert_products(df):
    conn = get_connection()
    cursor = conn.cursor()

    insert_query = """
    INSERT INTO products (product_name, category, price, stock_quantity)
    VALUES (%s, %s, %s, %s)
    """

    for _, row in df.iterrows():
        cursor.execute(insert_query, (
            row["product_name"],
            row["category"],
            round(row["price"], 2),
            row["stock_quantity"]
        ))

    conn.commit()
    cursor.close()
    conn.close()
def clean_sales(df):
    original_count = len(df)
    df = df.dropna(subset=["customer_id", "product_id"])
    df = df.drop_duplicates(subset=["transaction_id", "product_id"])
    df["transaction_date"] = df["transaction_date"].apply(
        lambda x: parser.parse(str(x)).date()
    )
    cleaned_count = len(df)
    return df, original_count, cleaned_count
def insert_orders_and_items(df):
    conn = get_connection()
    cursor = conn.cursor(dictionary=True)
    cursor.execute("SELECT customer_id, email FROM customers")
    customer_map = {row["email"]: row["customer_id"] for row in cursor.fetchall()}
    cursor.execute("SELECT product_id, product_name FROM products")
    product_map = {row["product_name"]: row["product_id"] for row in cursor.fetchall()}

    order_id_map = {}

    for _, row in df.iterrows():
        txn_id = row["transaction_id"]
        if txn_id not in order_id_map:
            cursor.execute(
                """
                INSERT INTO orders (customer_id, order_date, total_amount, status)
                VALUES (
                    (SELECT customer_id FROM customers WHERE customer_id IS NOT NULL LIMIT 1),
                    %s,
                    0,
                    %s
                )
                """,
                (row["transaction_date"], row["status"])
            )
            order_id_map[txn_id] = cursor.lastrowid

        order_id = order_id_map[txn_id]

        quantity = int(row["quantity"])
        unit_price = float(row["unit_price"])
        subtotal = quantity * unit_price

        cursor.execute(
            """
            INSERT INTO order_items (order_id, product_id, quantity, unit_price, subtotal)
            VALUES (
                %s,
                (SELECT product_id FROM products WHERE product_id IS NOT NULL LIMIT 1),
                %s,
                %s,
                %s
            )
            """,
            (order_id, quantity, unit_price, subtotal)
        )

    conn.commit()
    cursor.close()
    conn.close()


def main():
    reset_tables()
    data_dir = Path("../data")

    # Customers
    customers = pd.read_csv(data_dir / "customers_raw.csv")
    clean_cust, cust_orig, cust_clean = clean_customers(customers)
    print(f"Customers processed: {cust_orig}")
    print(f"Customers loaded: {cust_clean}")
    insert_customers(clean_cust)

    # Products
    products = pd.read_csv(data_dir / "products_raw.csv")
    clean_prod, prod_orig, prod_clean = clean_products(products)
    print(f"Products processed: {prod_orig}")
    print(f"Products loaded: {prod_clean}")
    insert_products(clean_prod)

    # Sales
    sales = pd.read_csv(data_dir / "sales_raw.csv")
    clean_sales_df, sales_orig, sales_clean = clean_sales(sales)
    print(f"Sales processed: {sales_orig}")
    print(f"Sales loaded: {sales_clean}")
    insert_orders_and_items(clean_sales_df)


if __name__ == "__main__":
    main()


