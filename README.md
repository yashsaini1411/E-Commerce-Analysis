# 🛒 E-Commerce Data Analysis Using SQL

## 📌 Project Overview

This project focuses on analyzing an e-commerce business's customer behaviour, product performance, sales trends, and inventory-related demand patterns using MySQL.

The objective is to transform raw transactional data into meaningful business insights that can help improve customer engagement, product performance, sales planning, and inventory management.

The analysis covers four major areas:

- **Customer Insights:** Understanding customer purchasing behaviour, engagement, repeat purchases, and revenue contribution.
- **Product Analysis:** Identifying high-performing products, category performance, product demand, and frequently purchased product combinations.
- **Sales Optimization:** Evaluating monthly sales trends, revenue growth, order volume, average order value, and sales performance.
- **Inventory Management:** Analyzing product demand, sales frequency, revenue-based product classification, and demand variability.

## 🎯 Business Problem

The e-commerce business needs a better understanding of its customers, products, sales performance, and product demand to support data-driven decisions.

The key business questions include:

- Which cities contribute the highest number of customers and revenue?
- How frequently do customers make purchases?
- Which products and categories generate the highest revenue?
- Which products are purchased most frequently?
- How do monthly sales, order volume, and average order value change over time?
- Which products have high or inconsistent demand?
- How can products be prioritized based on their revenue contribution?

The goal is to analyze customer, order, order-detail, and product data to identify business opportunities and provide actionable insights.

## 📂 Datasets

The project uses four datasets:

| Dataset | Description |
|---|---|
| `customers` | Contains customer information and details. |
| `orders` | Contains order information, including order date, customer ID, and total order amount. |
| `orderdetails` | Contains product-level transaction details, including product ID, quantity purchased, and price per unit. |
| `product` | Contains product information such as product name, category, and price. |

### Dataset Relationships

- `customer_id` connects the Customers table with the Orders table.
- `order_id` connects the Orders table with the OrderDetails table.
- `product_id` connects the OrderDetails table with the Product table.

These relationships allow customer-level, order-level, and product-level analysis.

## 🧹 Data Preparation

Before performing the analysis, the datasets were organized and used to support consistent SQL analysis.

The project works with four related tables:

- Customers
- Orders
- OrderDetails
- Product

The relationships between these tables were used to retrieve customer purchasing information, product-level sales, and order-level revenue through SQL queries and joins.

## 📊 Analysis Performed

### 1. Customer Insights

The objective was to understand customer purchasing patterns, engagement, and revenue contribution.

| Analysis | Description |
|---|---|
| Top Cities by Customer Count | Identified cities with the highest number of customers. |
| Customer Engagement | Analyzed customers based on their number of orders. |
| Customer Acquisition Trend | Identified monthly trends in first-time customer purchases. |
| Repeat vs One-Time Customers | Compared repeat customers with customers who purchased only once. |
| Purchase Frequency | Evaluated customer order frequency and average order value. |
| Historical Customer Spending | Calculated total historical spending for each customer. |
| City Revenue Contribution | Compared revenue generated across different cities. |

### 2. Product Analysis

The objective was to evaluate product and category performance and identify purchasing trends.

| Analysis | Description |
|---|---|
| High-Value Products | Identified products based on their average purchase quantity. |
| Category-Wise Customer Reach | Analyzed the number of unique customers purchasing from each category. |
| Low-Engagement Products | Identified products purchased by fewer than 40% of the customer base. |
| Top-Selling Products | Identified the top five products based on quantity sold. |
| Product Revenue Contribution | Evaluated product-level revenue contribution. |
| Category Performance | Compared categories based on revenue and quantity sold. |
| Product Purchase Frequency | Identified products appearing most frequently in transactions. |
| Monthly Product Demand | Analyzed product demand across different months. |
| Product Basket Analysis | Identified product combinations frequently purchased together. |

### 3. Sales Optimization

The objective was to evaluate sales performance and understand changes in revenue, order volume, and average order value.

| Analysis | Description |
|---|---|
| Month-over-Month Sales Trend | Calculated monthly revenue growth using the `LAG()` window function. |
| Monthly Order Volume | Analyzed changes in the number of orders each month. |
| Average Order Value | Evaluated monthly fluctuations in average order value. |
| Peak Sales Period | Identified months with the highest and lowest revenue. |
| Monthly Revenue Contribution | Calculated each month's percentage contribution to total revenue. |
| Order Value Segmentation | Divided orders into four groups using `NTILE(4)`. |
| Day-Wise Sales Performance | Identified days generating the highest revenue. |
| Cumulative Monthly Sales | Calculated running total revenue over time. |

### 4. Inventory Management

The objective was to understand product demand and prioritize products using sales and revenue-related indicators.

| Analysis | Description |
|---|---|
| Product Sales Frequency | Counted product-level sales records to understand transaction frequency. |
| ABC Product Classification | Classified products based on revenue contribution and cumulative revenue. |
| Average Monthly Demand | Calculated average monthly quantity sold for each product. |
| Product Demand Variability | Evaluated average, minimum, maximum, and standard deviation of monthly product demand. |

**Note:** The available dataset does not contain actual stock movement, opening stock, or closing stock information. Therefore, this section focuses on sales-based demand analysis and revenue prioritization rather than calculating actual inventory turnover or stockout rates.

## 💡 Key Business Insights

### Customer Insights

- Delhi recorded the highest customer count, with **16 customers**.
- April 2023 recorded the highest number of first-time purchasing customers, with **18 customers**.
- Out of 84 purchasing customers, **58 were repeat customers** and 26 were one-time customers.
- The repeat customer rate was **69.05%** among customers who made at least one purchase.
- Customer ID 57 placed the highest number of orders, with **8 orders** and an average order value of 74,250.
- Customer ID 32 recorded the highest historical spending, amounting to **889,000**.
- Chennai generated the highest city revenue, contributing **3,890,000**.

### Product Analysis

- Product ID 1 (Smartphone 6) and Product ID 8 (Wireless Earbuds) recorded an average purchase quantity of 2 per order-detail record.
- The Electronics category had the highest customer reach, with **79 unique customers**.
- Digital SLR Camera recorded the highest sales quantity, with **151 units sold**.
- Laptop 15 Pro generated the highest product revenue, amounting to **7,560,000**, contributing approximately **38.21%** of total product revenue.
- Electronics generated the highest category revenue of **12,758,000**, with 633 units sold.
- Digital SLR Camera appeared most frequently in order transactions.
- Digital SLR Camera and Wireless Earbuds were the most frequently purchased product combination, appearing together in **20 orders**.

### Sales Optimization

- September 2023 recorded the highest monthly revenue, amounting to **2,927,000**.
- February 2024 recorded the lowest monthly revenue, amounting to **396,000**.
- July 2023 recorded the highest month-over-month revenue growth, with an increase of **146.92%**.
- February 2024 recorded the largest month-over-month revenue decline, at **74.53%**.
- December 2023 recorded the highest increase in average order value, rising by **36,178.57** compared with the previous month.
- September 2023 contributed the highest share of total revenue, at **14.80%**.
- Sunday generated the highest day-wise revenue, amounting to **3,635,000**.

### Inventory Management

- Digital SLR Camera recorded the highest product sales-record frequency.
- Laptop 15 Pro was classified as an **A-category product** in the revenue-based ABC analysis.
- Digital SLR Camera recorded the highest average monthly demand, at approximately **12.58 units**.
- Smartphone 6 recorded the lowest average monthly demand, at **9 units**.
- Wireless Earbuds showed the highest demand variability, with a standard deviation of approximately **8.25**.

## 📈 Business Impact

The analysis provides insights that can support business decision-making:

- **Customer Retention:** Identify repeat customers and understand purchasing frequency to support customer retention strategies.
- **Customer Engagement:** Identify one-time and low-engagement customers for targeted promotional campaigns.
- **Product Optimization:** Focus on high-revenue and high-demand products while reviewing low-engagement products.
- **Marketing Strategy:** Use product basket analysis to identify opportunities for product bundling and cross-selling.
- **Sales Planning:** Use monthly revenue, order volume, and average order value trends to evaluate sales performance.
- **Inventory Prioritization:** Use demand variability and ABC classification to prioritize products for further inventory planning.

## 🛠️ Tools & Technologies

- **Database:** MySQL
- **Language:** SQL
- **Tool:** MySQL Workbench
- **Analysis Techniques:** Data Analysis, Exploratory Data Analysis (EDA), Customer Insights, Product Analysis, Sales Optimization, and Demand Analysis.

## 💻 SQL Concepts Used

- Basic Queries: `SELECT`, `WHERE`, `ORDER BY`, `LIMIT`
- Aggregate Functions: `SUM()`, `COUNT()`, `MIN()`, `MAX()`, `AVG()`
- Grouping and Filtering: `GROUP BY`, `HAVING`
- Joins: `INNER JOIN`, Self-JOIN
- Subqueries and Correlated Subqueries
- Common Table Expressions (CTEs)
- Window Functions: `LAG()`, `LEAD()`, `SUM() OVER()`, `AVG() OVER()`, `NTILE()`
- Date Functions: `DATE_FORMAT()`, `DATEDIFF()`
- Conditional Logic: `CASE WHEN`
- Data Analysis: Running Totals, Month-over-Month Growth, Revenue Contribution, ABC Classification, and Demand Variability.

## 📁 Project Structure

```text
E-Commerce-SQL-Analysis/
│
├── Datasets/
│   ├── customers.csv
│   ├── orders.csv
│   ├── orderdetails.csv
│   └── product.csv
│
├── Scripts/
    ├── Data_Cleaning.sql
│   ├── Customer_Insight.sql
│   ├── Product_Analysis.sql
│   ├── Sales_optimization.sql
│   └── Inventory_Management.sql
│
├── Steps & Insights/
│
├── Overview/
│
└── README.md
```

## 🚀 How to Run the Project

**1. Clone the repository**

```bash
git clone https://github.com/yashsaini1411/E-Commerce-Analysis
```

**2. Open MySQL Workbench** or your preferred MySQL client.

**3. Create the database**

```sql
CREATE DATABASE ecommerce_analysis;
USE ecommerce_analysis;
```

**4. Import the four CSV datasets** into their respective tables:

- customers
- orders
- orderdetails
- product

**5. Execute the SQL analysis scripts:**

```text
Customer_Insight.sql
Product_Analysis.sql
Sales_optimization.sql
Inventory_Management.sql
```

**6. Review the query results** to explore the findings and business insights.

## 📌 Conclusion

This project demonstrates how SQL can be used to analyze e-commerce data and solve practical business problems.

Through customer insights, product analysis, sales optimization, and inventory-related demand analysis, I explored customer purchasing patterns, identified high-performing products, evaluated sales trends, and analyzed product demand.

In addition to the platform-provided questions, I performed extra analysis to uncover further business insights.

The project strengthened my understanding of MySQL, data analysis, joins, subqueries, CTEs, and window functions, along with their practical application in business decision-making.
