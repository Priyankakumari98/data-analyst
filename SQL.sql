DESCRIBE sales_data;

-- Total Sales by Region
SELECT Region, SUM(Sales) AS Total_Sales
FROM sales_data
GROUP BY Region;

-- Top 5 Profitable Products
SELECT product_name AS Product_Name, SUM(Profit) AS Total_Profit
FROM sales_data
GROUP BY product_name
ORDER BY Total_Profit DESC
LIMIT 5;

-- Monthly Sales Trend
SELECT MONTH(Order_Date) AS Month, SUM(Sales) AS Total_Sales
FROM sales_data
GROUP BY Month
ORDER BY Month;

-- Discount Impact
SELECT Discount, AVG(Profit) AS Average_Profit
FROM sales_data
GROUP BY Discount;