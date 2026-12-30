-- Retail Sales & Customer Insights Analytics
-- Compatible with MySQL 8+

CREATE DATABASE IF NOT EXISTS retail_analytics;
USE retail_analytics;

CREATE TABLE customers (
    customer_id VARCHAR(10) PRIMARY KEY,
    customer_name VARCHAR(100),
    city VARCHAR(60),
    region VARCHAR(30),
    customer_segment VARCHAR(40)
);

CREATE TABLE products (
    product_id VARCHAR(10) PRIMARY KEY,
    product_name VARCHAR(100),
    category VARCHAR(60),
    sub_category VARCHAR(60)
);

CREATE TABLE sales (
    order_id VARCHAR(10) PRIMARY KEY,
    order_date DATE NOT NULL,
    customer_id VARCHAR(10) NOT NULL,
    product_id VARCHAR(10) NOT NULL,
    quantity INT NOT NULL,
    unit_price DECIMAL(12,2),
    discount DECIMAL(5,2),
    sales DECIMAL(14,2),
    cost DECIMAL(14,2),
    profit DECIMAL(14,2),
    payment_method VARCHAR(40),
    CONSTRAINT fk_sales_customer FOREIGN KEY (customer_id) REFERENCES customers(customer_id),
    CONSTRAINT fk_sales_product FOREIGN KEY (product_id) REFERENCES products(product_id)
);

-- Import customers.csv and products.csv first, then load sales.csv.
-- MySQL Workbench: right-click table > Table Data Import Wizard.
-- For sales.csv, map only columns present in the sales table; use the
-- companion denormalized retail_sales.csv for Power BI / Python.

-- 1. Overall KPIs
SELECT ROUND(SUM(sales),2) AS total_revenue,
       ROUND(SUM(profit),2) AS total_profit,
       COUNT(*) AS total_orders,
       COUNT(DISTINCT customer_id) AS unique_customers,
       ROUND(SUM(sales)/COUNT(*),2) AS average_order_value,
       ROUND(SUM(profit)/SUM(sales)*100,2) AS profit_margin_pct
FROM sales;

-- 2. Monthly revenue and profit
SELECT DATE_FORMAT(order_date,'%Y-%m') AS month,
       ROUND(SUM(sales),2) AS revenue,
       ROUND(SUM(profit),2) AS profit
FROM sales
GROUP BY DATE_FORMAT(order_date,'%Y-%m')
ORDER BY month;

-- 3. Category performance
SELECT p.category, SUM(s.quantity) AS units_sold,
       ROUND(SUM(s.sales),2) AS revenue, ROUND(SUM(s.profit),2) AS profit
FROM sales s JOIN products p ON s.product_id=p.product_id
GROUP BY p.category ORDER BY revenue DESC;

-- 4. Regional performance
SELECT c.region, ROUND(SUM(s.sales),2) AS revenue,
       ROUND(SUM(s.profit),2) AS profit
FROM sales s JOIN customers c ON s.customer_id=c.customer_id
GROUP BY c.region ORDER BY revenue DESC;

-- 5. Top 10 products by revenue
SELECT p.product_name, ROUND(SUM(s.sales),2) AS revenue,
       SUM(s.quantity) AS units_sold
FROM sales s JOIN products p ON s.product_id=p.product_id
GROUP BY p.product_id,p.product_name
ORDER BY revenue DESC LIMIT 10;

-- 6. Customer segment analysis
SELECT c.customer_segment, COUNT(DISTINCT c.customer_id) AS customers,
       ROUND(SUM(s.sales),2) AS revenue, ROUND(SUM(s.profit),2) AS profit
FROM sales s JOIN customers c ON s.customer_id=c.customer_id
GROUP BY c.customer_segment ORDER BY revenue DESC;

-- 7. Discount impact
SELECT CASE WHEN discount=0 THEN 'No discount'
            WHEN discount<=0.10 THEN '1-10%'
            WHEN discount<=0.15 THEN '11-15%'
            ELSE 'Above 15%' END AS discount_band,
       COUNT(*) AS orders, ROUND(SUM(sales),2) AS revenue,
       ROUND(AVG(profit),2) AS average_profit_per_order
FROM sales GROUP BY discount_band ORDER BY discount_band;

-- 8. Repeat customers
SELECT customer_id, COUNT(*) AS order_count, ROUND(SUM(sales),2) AS lifetime_revenue
FROM sales GROUP BY customer_id HAVING COUNT(*) > 1
ORDER BY lifetime_revenue DESC;

-- 9. Month-over-month revenue change
WITH monthly AS (
    SELECT DATE_FORMAT(order_date,'%Y-%m') AS month, SUM(sales) AS revenue
    FROM sales GROUP BY DATE_FORMAT(order_date,'%Y-%m')
)
SELECT month, ROUND(revenue,2) AS revenue,
       ROUND((revenue-LAG(revenue) OVER (ORDER BY month)) /
             NULLIF(LAG(revenue) OVER (ORDER BY month),0)*100,2) AS mom_growth_pct
FROM monthly ORDER BY month;
