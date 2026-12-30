# Power BI Dashboard Build Guide

## 1. Load data
1. Open Power BI Desktop.
2. Select **Get Data > Text/CSV** and import `data/retail_sales.csv`.
3. Select **Transform Data**.
4. Set `order_date` to Date; quantity to Whole Number; sales, cost, profit and unit_price to Decimal Number; discount to Decimal Number.
5. Select **Close & Apply**.

## 2. Create measures (Modeling > New measure)
```DAX
Total Revenue = SUM(retail_sales[sales])

Total Profit = SUM(retail_sales[profit])

Total Orders = DISTINCTCOUNT(retail_sales[order_id])

Unique Customers = DISTINCTCOUNT(retail_sales[customer_id])

Average Order Value = DIVIDE([Total Revenue], [Total Orders])

Profit Margin % = DIVIDE([Total Profit], [Total Revenue])

Units Sold = SUM(retail_sales[quantity])
```

## 3. Recommended one-page dashboard layout
- Top row: cards for Total Revenue, Total Profit, Total Orders, Average Order Value and Profit Margin %.
- Middle left: line chart with `order_date` (month) on X-axis and Total Revenue on Y-axis.
- Middle right: clustered bar chart with category and Total Revenue.
- Bottom left: bar chart with region and Total Profit.
- Bottom right: bar chart with product_name and Total Revenue (Top N = 10).
- Add slicers for order_date, region, category and customer_segment.

## 4. Design checklist
- Use a clear title: **Retail Sales & Customer Insights**.
- Format revenue/profit as currency or consistent numeric units.
- Format Profit Margin % as percentage.
- Sort month chronologically, not alphabetically. If needed, create a month-start date column.
- Use consistent labels, readable fonts and restrained colors.
- Add a tooltip or subtitle explaining that this is a synthetic portfolio dataset.

## 5. Insights to write after building
Record three evidence-based findings from your visuals:
1. Highest-revenue category and its share of total revenue.
2. Highest-profit region and its profit contribution.
3. Revenue trend or discount band with an interesting profit pattern.

Do not invent findings. Read the actual chart values first, then write concise business recommendations.
