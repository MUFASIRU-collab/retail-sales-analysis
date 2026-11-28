
USE retail_sales;

-- 1. Total revenue by payment method
SELECT
    Payment_Method,
    SUM(Sales_Amount) AS Total_Revenue
FROM sales
GROUP BY Payment_Method
ORDER BY Total_Revenue DESC;

-- 2. Number of transactions by payment method
SELECT
    Payment_Method,
    COUNT(Order_ID) AS Total_Transactions
FROM sales
GROUP BY Payment_Method
ORDER BY Total_Transactions DESC;

-- 3. Average transaction value
SELECT
    Payment_Method,
    AVG(Sales_Amount) AS Average_Transaction
FROM sales
GROUP BY Payment_Method;
