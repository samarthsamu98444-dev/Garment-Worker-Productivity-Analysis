
import pandas as pd
import sqlite3
from pathlib import Path

# 1. Load the CSV file
csv_path = Path(
    r"C:\Users\samar\Downloads\productivity+prediction+of+garment+employees\garments_worker_productivity.csv"
)

df = pd.read_csv(csv_path)

# 2. Inspect the dataset
print("First 5 rows:")
print(df.head())

print("\nDataset shape (rows, columns):")
print(df.shape)

print("\nMissing values:")
print(df.isnull().sum())

print("\nColumn names:")
print(df.columns.tolist())

# 3. Connect to SQLite database
conn = sqlite3.connect("garments.db")

# 4. Store the DataFrame in SQLite
df.to_sql(
    "garments_productivity",
    conn,
    if_exists="replace",
    index=False
)

print("\nGarment productivity table created successfully!")

# 5. Verify data transfer
result = pd.read_sql_query(
    "SELECT COUNT(*) AS total_rows FROM garments_productivity",
    conn
)

print("\nTotal records transferred:")
print(result)

# 6. Check table structure
schema = pd.read_sql_query(
    "PRAGMA table_info(garments_productivity)",
    conn
)

print("\nGarment productivity table schema:")
print(schema)

conn.close()

print("\nDatabase connection closed successfully!")
