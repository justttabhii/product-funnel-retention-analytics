
# Project: Product Funnel, Conversion & Customer Retention Analytics
# Purpose: Calculate business metrics using Pandas.

from pathlib import Path
import pandas as pd

# Locate the project data folder.
PROJECT_DIR = Path(__file__).resolve().parent.parent
DATA_DIR = PROJECT_DIR / "data"

# Load the CSV files.
users = pd.read_csv(DATA_DIR / "users.csv")
events = pd.read_csv(DATA_DIR / "events.csv")
orders = pd.read_csv(DATA_DIR / "orders.csv")

# Convert text timestamps into date/time values.
events["event_time"] = pd.to_datetime(events["event_time"], errors="coerce")
orders["order_time"] = pd.to_datetime(orders["order_time"], errors="coerce")

# 1. Overall revenue and average order value.
print("=== OVERALL REVENUE ===")
total_orders = len(orders)
total_revenue = orders["revenue"].sum()
average_order_value = orders["revenue"].mean()

print("Total orders:", total_orders)
print("Total revenue:", round(total_revenue, 2))
print("Average order value:", round(average_order_value, 2))

# 2. Monthly revenue and order counts.
print("\n=== MONTHLY REVENUE ===")
orders["order_month"] = orders["order_time"].dt.to_period("M")

monthly = orders.groupby("order_month").agg(
    orders=("order_id", "count"),
    revenue=("revenue", "sum"),
)

monthly["average_order_value"] = monthly["revenue"] / monthly["orders"]

print(monthly.round(2))

# 3. Purchase rate by acquisition channel.
print("\n=== PURCHASE RATE BY CHANNEL ===")

purchasers = events.loc[
    events["event_name"] == "purchase", "user_id"
].drop_duplicates()

users["has_purchase"] = users["user_id"].isin(purchasers)

channel_results = users.groupby("acquisition_channel").agg(
    users=("user_id", "nunique"),
    purchasers=("has_purchase", "sum"),
)

channel_results["purchase_rate_pct"] = (
    100 * channel_results["purchasers"] / channel_results["users"]
)

print(channel_results.round(2))

# 4. Repeat-purchase retention by first-purchase month.
print("\n=== MONTHLY CUSTOMER RETENTION ===")

valid_orders = orders.dropna(subset=["order_time"]).copy()
valid_orders["order_month"] = valid_orders["order_time"].dt.to_period("M")

# Find the first order month for each customer.
first_orders = valid_orders.groupby("user_id")["order_month"].min()

valid_orders["cohort_month"] = valid_orders["user_id"].map(first_orders)

# Count each customer once per calendar month.
customer_months = valid_orders[
    ["user_id", "cohort_month", "order_month"]
].drop_duplicates()

customer_months["months_since_first_purchase"] = (
    (customer_months["order_month"].dt.year -
     customer_months["cohort_month"].dt.year) * 12
    + customer_months["order_month"].dt.month
    - customer_months["cohort_month"].dt.month
)

retention = customer_months.groupby(
    ["cohort_month", "months_since_first_purchase"]
)["user_id"].nunique().reset_index(name="retained_customers")

cohort_sizes = first_orders.groupby(first_orders).size()
cohort_sizes.index.name = "cohort_month"
cohort_sizes.name = "cohort_customers"

retention = retention.join(
    cohort_sizes, on="cohort_month"
)

retention["retention_pct"] = (
    100 * retention["retained_customers"] / retention["cohort_customers"]
)

print(retention.round(2).to_string(index=False))
