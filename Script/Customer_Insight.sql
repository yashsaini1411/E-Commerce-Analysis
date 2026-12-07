-- Customer Insight

-- Top 3 Cities With Highest Customer

SELECT Location,
COUNT(customer_id) AS number_of_customers
FROM customers
GROUP BY Location
ORDER BY number_of_customers DESC
LIMIT 3;

-- Engagement Depth Analysis(How many customer who placed 1 order, 2 order etc.)
WITH cte AS(
	SELECT customer_id,
    COUNT(*) AS NumberOfOrder
    FROM orders
    GROUP BY customer_id
)
SELECT NumberOfOrder,
COUNT(*) AS CustomerCount
FROM cte
GROUP BY NumberOfOrder
ORDER BY NumberOfOrder;

-- Customer Acquistion Trend( no of customer who made first purchase on monthly basis)

WITH cte AS(
    SELECT DATE_FORMAT(MIN(Order_Date),'%Y-%m') AS FirstPurchaseMonth,
    COUNT(DISTINCT customer_id) AS total_cus
    FROM orders
    GROUP BY customer_id
)
SELECT FirstPurchaseMonth,
SUM(total_cus) AS TotalNewCustomers
FROM cte
GROUP BY FirstPurchaseMonth
ORDER BY FirstPurchaseMonth;

-- Repeat vs one-time customer
WITH Total_order AS(
SELECT customer_id,
COUNT(*) AS No_Of_order
FROM orders
GROUP BY customer_id
)
SELECT 
SUM(CASE WHEN No_Of_order=1 THEN 1 ELSE 0 END) AS One_time_customer,
SUM(CASE WHEN No_Of_order>1 THEN 1 ELSE 0 END) AS Repeat_customer,
(SUM(CASE WHEN No_Of_order>1 THEN 1 ELSE 0 END)/(SELECT COUNT(DISTINCT customer_id) FROM orders))*100 AS Repeat_Rate
FROM Total_order;

-- Customer Purchase Frequency and Spending Behaviour
SELECT customer_id,
COUNT(order_id) AS Total_Orders,
AVG(Total_Amount) AS Average_order_Value,
MAX(Total_Amount) AS Max_Purchase_Amount,
MIN(Total_Amount) AS Min_Purchase_Amount
FROM orders
GROUP BY Customer_id
ORDER BY Total_Orders DESC;

-- Customer Lifetime Value (CLV)
SELECT customer_id,
SUM(Total_Amount) AS Total_Spending,
AVG(Total_Amount) AS Average_order_Value
FROM orders
GROUP BY customer_id
ORDER BY Total_Spending DESC
LIMIT 10;

-- Customer Revenue Contribution by City
SELECT c.Location,
SUM(o.Total_Amount) AS Total_Revenue,
COUNT(DISTINCT c.customer_id) AS Total_Customers,
AVG(o.Total_Amount) AS Average_Revenue_Generate
FROM customers c
INNER JOIN orders o
ON c.customer_id = o.customer_id
GROUP BY c.Location
ORDER BY Total_Revenue DESC;