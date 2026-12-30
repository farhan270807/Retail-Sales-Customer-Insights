# Retail Sales & Customer Insights Analytics

An end-to-end portfolio project demonstrating **Python, SQL, Excel and Power BI** skills through a retail sales dataset containing 5,000 order records, 500 customers and 36 products across four regions.

## Business objective
Analyze sales, profit, product performance, regional trends and customer segments to help a retail business make evidence-based decisions.

## Tools
- Python: pandas, NumPy, Matplotlib
- SQL: MySQL 8+
- Excel: KPI summary and raw-data workbook
- Power BI: interactive dashboard (build instructions in `powerbi/POWER_BI_GUIDE.md`)

## Repository structure
```text
retail-sales-customer-insights/
├── data/
│   ├── retail_sales.csv
│   ├── customers.csv
│   └── products.csv
├── excel/
│   └── Retail_Sales_Analysis.xlsx
├── python/
│   └── analyze_sales.py
├── sql/
│   └── retail_analytics.sql
├── powerbi/
│   └── POWER_BI_GUIDE.md
├── outputs/                 # created when Python analysis runs
├── requirements.txt
├── .gitignore
└── README.md
```

## Dataset
The dataset is synthetic and created for learning and portfolio demonstration. It covers January 2024–December 2025 and includes order date, customer, product, category, region, quantity, unit price, discount, sales, cost, profit and payment method. It does not contain real customer information.

## Quick start
1. Download or clone this repository.
2. Install Python 3.9 or later.
3. Install dependencies:
   ```bash
   pip install -r requirements.txt
   ```
4. Run the analysis from the project root:
   ```bash
   python python/analyze_sales.py
   ```
5. Open `outputs/` to review KPI tables and charts.
6. Open `excel/Retail_Sales_Analysis.xlsx` for the Excel workbook.
7. Follow `powerbi/POWER_BI_GUIDE.md` to build the interactive Power BI dashboard.
8. Run the SQL script in MySQL Workbench. Import the dimension CSVs before sales data. See comments in the SQL file.

## Business questions answered
1. What are total revenue, profit, order count and average order value?
2. How do revenue and profit change month by month?
3. Which product categories and products generate the most revenue?
4. Which regions contribute most to sales and profit?
5. Which customer segments contribute the most revenue?
6. How do discount bands relate to average order profit?
7. Which customers have placed repeat orders?

## Suggested business recommendations
Use the actual outputs to identify the strongest category and region, then propose targeted promotions or inventory planning. Compare discount bands using profit rather than revenue alone. Prioritize customer retention initiatives for high-value repeat buyers. Do not claim a category or region is best until you verify the generated analysis.

## Data quality and limitations
- Data is synthetic, not company transaction data.
- Sales and profit are calculated at order-line level; each row represents one order record.
- The sample is suitable for demonstrating analytics workflows, not for making real commercial decisions.
- Validate assumptions and inspect generated outputs before writing conclusions.

## Resume-ready project description
**Retail Sales & Customer Insights Analytics | Python, SQL, Excel, Power BI**
- Analyzed 5,000 synthetic retail order records to evaluate revenue, profit, product, regional and customer-segment performance.
- Used Python (Pandas, NumPy and Matplotlib) for data validation, exploratory analysis, KPI calculation and visualization.
- Wrote MySQL queries using joins, aggregations, CTEs and window functions to answer business questions and measure month-over-month growth.
- Prepared an Excel KPI workbook and designed an interactive Power BI dashboard specification for business reporting.

## GitHub publishing
Suggested repository name: `retail-sales-customer-insights`
Suggested description: `End-to-end retail analytics project using Python, MySQL, Excel and Power BI to analyze sales, profit, products, regions and customer segments.`
Add relevant topics: `data-analytics`, `python`, `sql`, `mysql`, `excel`, `power-bi`, `pandas`, `business-intelligence`.

## Author
Add your name, LinkedIn and GitHub profile here before publishing.
