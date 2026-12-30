"""
Retail Sales & Customer Insights Analytics
Run from project root: python python/analyze_sales.py
"""
from pathlib import Path
import pandas as pd
import matplotlib.pyplot as plt

ROOT = Path(__file__).resolve().parents[1]
DATA = ROOT / "data" / "retail_sales.csv"
OUT = ROOT / "outputs"
OUT.mkdir(exist_ok=True)

df = pd.read_csv(DATA, parse_dates=["order_date"])

# 1. Data quality checks
print("Shape:", df.shape)
print("Missing values:\n", df.isna().sum())
print("Duplicate order IDs:", df["order_id"].duplicated().sum())
assert (df["quantity"] > 0).all(), "Quantity must be positive"
assert (df["sales"] >= 0).all(), "Sales cannot be negative"

# 2. KPI calculations
total_revenue = df["sales"].sum()
total_profit = df["profit"].sum()
total_orders = df["order_id"].nunique()
unique_customers = df["customer_id"].nunique()
aov = total_revenue / total_orders
profit_margin = total_profit / total_revenue

kpis = pd.DataFrame({
    "metric": ["Total Revenue", "Total Profit", "Total Orders", "Unique Customers",
               "Average Order Value", "Profit Margin"],
    "value": [total_revenue, total_profit, total_orders, unique_customers, aov, profit_margin]
})
kpis.to_csv(OUT / "kpi_summary.csv", index=False)

# 3. Business analysis
monthly = (df.assign(month=df["order_date"].dt.to_period("M").astype(str))
           .groupby("month", as_index=False)[["sales", "profit"]].sum())
category = (df.groupby("category", as_index=False)[["sales", "profit", "quantity"]]
            .sum().sort_values("sales", ascending=False))
region = (df.groupby("region", as_index=False)[["sales", "profit"]]
          .sum().sort_values("sales", ascending=False))
top_products = (df.groupby(["product_id", "product_name"], as_index=False)[["sales", "profit", "quantity"]]
                .sum().sort_values("sales", ascending=False).head(10))
segment = (df.groupby("customer_segment", as_index=False)[["sales", "profit"]]
           .sum().sort_values("sales", ascending=False))

for name, frame in [("monthly_trends", monthly), ("category_performance", category),
                    ("regional_performance", region), ("top_10_products", top_products),
                    ("customer_segments", segment)]:
    frame.to_csv(OUT / f"{name}.csv", index=False)

# 4. Charts
plt.figure(figsize=(11, 5))
plt.plot(monthly["month"], monthly["sales"], marker="o")
plt.title("Monthly Revenue Trend"); plt.xlabel("Month"); plt.ylabel("Revenue")
plt.xticks(rotation=60); plt.tight_layout()
plt.savefig(OUT / "monthly_revenue_trend.png", dpi=160); plt.close()

plt.figure(figsize=(8, 5))
plt.bar(category["category"], category["sales"])
plt.title("Revenue by Product Category"); plt.xlabel("Category"); plt.ylabel("Revenue")
plt.xticks(rotation=20); plt.tight_layout()
plt.savefig(OUT / "category_revenue.png", dpi=160); plt.close()

print("\nKEY PERFORMANCE INDICATORS")
print(kpis.to_string(index=False))
print("\nAnalysis complete. See the outputs/ folder.")
