use ecommerce_project;
select * from amazon_sales

select count(*) from amazon_sales
--=====================================================
--Total Revenue
SELECT SUM(Amount) AS total_revenue
FROM amazon_sales;
--======================================================
--Average Order Value (AOV)
SELECT AVG(Amount) AS average_order_value
FROM amazon_sales;
--===================================================
--Top Categories by Revenue
SELECT Category,
       SUM(Amount) AS revenue
FROM amazon_sales
GROUP BY Category
ORDER BY revenue DESC;
--==================================================
--Top Categories by Orders
SELECT Category,
       COUNT(*) AS total_orders
FROM amazon_sales
GROUP BY Category
ORDER BY total_orders DESC;
--======================================================
--Top States by Revenue
SELECT `ship-state`,
       SUM(Amount) AS revenue
FROM amazon_sales
GROUP BY `ship-state`
ORDER BY revenue DESC
LIMIT 10;
--===================================================
--Top Cities by Orders
SELECT `ship-city`,
       COUNT(*) AS total_orders
FROM amazon_sales
GROUP BY `ship-city`
ORDER BY total_orders DESC
LIMIT 10;
--=============================================
--Monthly Revenue Trend
SELECT MONTH(Date) AS month,
       SUM(Amount) AS revenue
FROM amazon_sales
GROUP BY month
ORDER BY month;

-- ====================================
--SQL CUSTOMER BEHAVIOR ANALYSIS
--====================================

--Size Preference
--===================================
SELECT Size,
       COUNT(*) AS total_orders
FROM amazon_sales
GROUP BY Size
ORDER BY total_orders DESC;

--================================================
--Category vs Size
--=================================================
SELECT Category,
       Size,
       COUNT(*) AS total_orders
FROM amazon_sales
GROUP BY Category, Size
ORDER BY Category;

--==============================================
B2B vs Normal Customers
--===============================================
SELECT B2B,
       COUNT(*) AS total_orders
FROM amazon_sales
GROUP BY B2B;

--=====================================================
--Sales Channel Analysis
--=====================================================
SELECT `Sales Channel`,
       COUNT(*) AS total_orders
FROM amazon_sales
GROUP BY `Sales Channel`;

--======================================================
--Fulfillment Analysis
--======================================================
SELECT Fulfilment,
       COUNT(*) AS total_orders
FROM amazon_sales
GROUP BY Fulfilment;

--============================================================
--Service Level Analysis
--============================================================
SELECT `ship-service-level`,
       COUNT(*) AS total_orders
FROM amazon_sales
GROUP BY `ship-service-level`;

--=================================================
--Quantity Analysis
--=================================================
SELECT Qty,
       COUNT(*) AS total_orders
FROM amazon_sales
GROUP BY Qty
ORDER BY Qty;

--===========================================================
--Average Quantity by Category
--===========================================================
SELECT Category,
       AVG(Qty) AS avg_quantity
FROM amazon_sales
GROUP BY Category
ORDER BY avg_quantity DESC;

--=========================================================
--SUPPLY CHAIN ANALYSIS
--=========================================================
-- Order Status Distribution

SELECT Status,
       COUNT(*) AS total_orders
FROM amazon_sales
GROUP BY Status
ORDER BY total_orders DESC;

-- Cancellation Percentage

SELECT 
    (SUM(CASE WHEN Status = 'Cancelled' THEN 1 ELSE 0 END) * 100.0) 
    / COUNT(*) AS cancellation_percentage
FROM amazon_sales;

-- Returned Orders

SELECT COUNT(*) AS returned_orders
FROM amazon_sales
WHERE Status = 'Returned';

-- Courier Status Analysis

SELECT `Courier Status`,
       COUNT(*) AS total_orders
FROM amazon_sales
GROUP BY `Courier Status`
ORDER BY total_orders DESC;

-- Category-wise Cancellation

SELECT Category,
       COUNT(*) AS cancelled_orders
FROM amazon_sales
WHERE Status = 'Cancelled'
GROUP BY Category
ORDER BY cancelled_orders DESC;

-- State-wise Cancellation

SELECT `ship-state`,
       COUNT(*) AS cancelled_orders
FROM amazon_sales
WHERE Status = 'Cancelled'
GROUP BY `ship-state`
ORDER BY cancelled_orders DESC
LIMIT 10;

-- Service Level vs Status

SELECT `ship-service-level`,
       Status,
       COUNT(*) AS total_orders
FROM amazon_sales
GROUP BY `ship-service-level`, Status
ORDER BY `ship-service-level`;.

-- Fulfillment vs Status

SELECT Fulfilment,
       Status,
       COUNT(*) AS total_orders
FROM amazon_sales
GROUP BY Fulfilment, Status
ORDER BY Fulfilment;


-- Qty = 0 Investigation

SELECT Status,
       COUNT(*) AS total_orders
FROM amazon_sales
WHERE Qty = 0
GROUP BY Status;

-- Top Cancelled Cities

SELECT `ship-city`,
       COUNT(*) AS cancelled_orders
FROM amazon_sales
WHERE Status = 'Cancelled'
GROUP BY `ship-city`
ORDER BY cancelled_orders DESC
LIMIT 10;





