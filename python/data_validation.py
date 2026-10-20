
# Project: Product Funnel, Conversion & Customer Retention Analytics
# Purpose: Inspect CSV files and perform basic data-quality checks.

from pathlib import Path
import pandas as pd

# Find the project's data folder relative to this Python file.
PROJECT_DIR = Path(__file__).resolve().parent.parent
DATA_DIR = PROJECT_DIR / "data"

# Load the three CSV files into Pandas DataFrames.
users = pd.read_csv(DATA_DIR / "users.csv")
events = pd.read_csv(DATA_DIR / "events.csv")
orders = pd.read_csv(DATA_DIR / "orders.csv")

# A DataFrame is a table of rows and columns in Pandas.
datasets = {
    "users": users,
    "events": events,
    "orders": orders,
}

# 1. Check the number of rows and columns in each file.
print("=== DATASET SIZES ===")
for name, df in datasets.items():
    print(f"{name}: {df.shape[0]} rows, {df.shape[1]} columns")

# 2. Check for missing values in each column.
print("\n=== MISSING VALUES ===")
for name, df in datasets.items():
    print(f"\n{name}:")
    print(df.isnull().sum())

# 3. Check for completely duplicated rows.
print("\n=== DUPLICATE ROWS ===")
for name, df in datasets.items():
    print(f"{name}: {df.duplicated().sum()} duplicate rows")

# 4. Check whether the main ID columns contain duplicate values.
print("\n=== DUPLICATE IDs ===")
id_columns = {
    "users": ("user_id", users),
    "events": ("event_id", events),
    "orders": ("order_id", orders),
}

for name, (column, df) in id_columns.items():
    print(f"{name} duplicate {column} values: {df[column].duplicated().sum()}")

# 5. Preview a few rows to inspect the data.
print("\n=== USERS PREVIEW ===")
print(users.head())

print("\n=== EVENTS PREVIEW ===")
print(events.head())

print("\n=== ORDERS PREVIEW ===")
print(orders.head())


# 6. Validate date/time columns.
print("\n=== DATE/TIME VALIDATION ===")

event_times = pd.to_datetime(events["event_time"], errors="coerce")
order_times = pd.to_datetime(orders["order_time"], errors="coerce")

print("Invalid event timestamps:", event_times.isna().sum())
print("Invalid order timestamps:", order_times.isna().sum())

# 7. Check whether event and order user IDs exist in users.csv.
print("\n=== USER RELATIONSHIP CHECKS ===")

known_user_ids = set(users["user_id"])

events_without_user = (~events["user_id"].isin(known_user_ids)).sum()
orders_without_user = (~orders["user_id"].isin(known_user_ids)).sum()

print("Events without a matching user:", events_without_user)
print("Orders without a matching user:", orders_without_user)

# 8. Summarize event types.
print("\n=== EVENT COUNTS ===")
print(events["event_name"].value_counts())
