
-- Revenue by platform (cancelled orders excluded)
SELECT Platform, SUM(Quantity * Unit_Price) AS Revenue
FROM Orders
WHERE Delivery_Status = 'Delivered'
GROUP BY Platform;

-- Average delivery time by city (delivered orders only)
SELECT City, AVG(Delivery_Time_Minutes) AS Avg_Delivery
FROM Orders
WHERE Delivery_Status = 'Delivered'
GROUP BY City;

-- Revenue by product category (cancelled orders excluded)
SELECT Product_Category,
SUM(Quantity * Unit_Price) AS Revenue
FROM Orders
WHERE Delivery_Status = 'Delivered'
GROUP BY Product_Category
ORDER BY Revenue DESC;

-- Cancellation rate by platform
SELECT Platform,
100.0 * SUM(CASE WHEN Delivery_Status = 'Cancelled' THEN 1 ELSE 0 END) / COUNT(*) AS Cancellation_Rate_Pct
FROM Orders
GROUP BY Platform;

-- Average rating by platform (delivered orders only)
SELECT Platform, AVG(Rating) AS Avg_Rating
FROM Orders
WHERE Delivery_Status = 'Delivered'
GROUP BY Platform;
