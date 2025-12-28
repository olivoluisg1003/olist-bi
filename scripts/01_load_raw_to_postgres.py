import pandas as pd
from pathlib import Path
from sqlalchemy import create_engine

# -----------------------------
# Paths
# -----------------------------
BASE_DIR = Path(__file__).resolve().parent.parent
RAW_DIR = BASE_DIR / "data" / "raw"

# -----------------------------
# Database connection
# -----------------------------
DB_USER = "postgres"
DB_PASSWORD = "vroahvroah"   # CAMBIA si tu password es otro
DB_HOST = "localhost"
DB_PORT = "5432"
DB_NAME = "olist_bi"

engine = create_engine(
    f"postgresql+psycopg2://{DB_USER}:{DB_PASSWORD}@{DB_HOST}:{DB_PORT}/{DB_NAME}"
)

# -----------------------------
# Files to load
# -----------------------------
files = {
    "olist_orders_dataset.csv": "orders",
    "olist_order_items_dataset.csv": "order_items",
    "olist_customers_dataset.csv": "customers",
    "olist_products_dataset.csv": "products",
    "olist_sellers_dataset.csv": "sellers",
    "olist_order_payments_dataset.csv": "order_payments",
    "olist_order_reviews_dataset.csv": "order_reviews",
    "olist_geolocation_dataset.csv": "geolocation",
    "product_category_name_translation.csv": "category_translation",
}

# -----------------------------
# Load CSVs into raw schema
# -----------------------------
for csv_file, table_name in files.items():
    file_path = RAW_DIR / csv_file
    print(f"Loading {csv_file} into raw.{table_name}")

    df = pd.read_csv(file_path)
    df.to_sql(
        table_name,
        engine,
        schema="raw",
        if_exists="replace",
        index=False
    )

    print(f"✔ Loaded raw.{table_name} | rows: {len(df)}")

print("✅ All raw tables loaded successfully.")
