-- Inventory Management
-- Inventory Refresh Rate (Product with fastest turn over rate)

SELECT p.product_id,p.Name,
COUNT(*) AS SalesFrequency
FROM orderdetails od
INNER JOIN product p
ON p.product_id = od.product_id
GROUP BY p.product_id,p.Name
ORDER BY SalesFrequency DESC
LIMIT 5;

-- products contribute the most sales revenue and should receive higher inventory-management priority

WITH cte AS(
SELECT p.Name,
SUM(od.Quantity_Purchase * od.Price_Per_Unit) AS Total_Revenue,
ROUND((SUM(od.Quantity_Purchase * od.Price_Per_Unit)/(SELECT SUM(Quantity_Purchase * Price_Per_Unit) FROM orderdetails))*100,2) AS Revenue_Contri
FROM product p
INNER JOIN orderdetails od
ON p.product_id = od.product_id
GROUP BY p.Name
),
cte2 AS(
SELECT *,
SUM(Revenue_Contri) OVER(ORDER BY Total_Revenue DESC) AS Cumulative_Revenue_percen
FROM cte
)
SELECT *,
CASE
	WHEN Cumulative_Revenue_percen<80 THEN 'A'
    WHEN Cumulative_Revenue_percen<95 THEN 'B'
    ELSE 'C'
END AS Category
FROM cte2;

-- Average Monthly Product Demand (Calculate the average monthly quantity sold for each product)
WITH cte AS(
SELECT DATE_FORMAT(o.Order_Date,'%Y-%m') AS Order_Month,od.product_id,
SUM(od.Quantity_Purchase) AS Monthly_Quantity_Sold
FROM orders o
INNER JOIN orderdetails od
ON o.order_id = od.order_id
GROUP BY Order_Month,od.product_id
)
SELECT p.Name AS Product_Name,
AVG(c.Monthly_quantity_Sold) AS Average_Monthly_Quantity
FROM cte c
INNER JOIN product p
ON p.product_id = c.product_id
GROUP BY Product_Name
ORDER BY Average_Monthly_Quantity DESC;

-- Product Demand Variability
WITH cte AS(
SELECT DATE_FORMAT(o.Order_Date,'%Y-%m') AS Order_Month,od.product_id,
SUM(od.Quantity_Purchase) AS Monthly_Quantity_Sold
FROM orders o
INNER JOIN orderdetails od
ON o.order_id = od.order_id
GROUP BY Order_Month,od.product_id
)
SELECT p.Name AS Product_Name,
AVG(c.Monthly_quantity_Sold) AS Average_Monthly_Demand,
MIN(c.Monthly_quantity_Sold) AS Min_Monthly_Demand,
MAX(c.Monthly_quantity_Sold) AS Max_Monthly_Demand,
STDDEV_POP(c.Monthly_Quantity_Sold) AS Demand_Variability
FROM cte c
INNER JOIN product p
ON p.product_id = c.product_id
GROUP BY Product_Name
ORDER BY Average_Monthly_Demand DESC;
