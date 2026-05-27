
SELECT Platform, SUM(Quantity * Unit_Price) AS Revenue
FROM Orders
GROUP BY Platform;

SELECT City, AVG(Delivery_Time_Minutes) AS Avg_Delivery
FROM Orders
GROUP BY City;

SELECT Product_Category,
SUM(Quantity * Unit_Price) AS Revenue
FROM Orders
GROUP BY Product_Category
ORDER BY Revenue DESC;
