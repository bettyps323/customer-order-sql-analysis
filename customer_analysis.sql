-- CUSTOMER AND ORDER ANALYSIS
-- Project: SQL Data Analysis

-- 1. Display all customers
SELECT *
FROM Customers;

-- 2. Filter customers from London
SELECT *
FROM Customers
WHERE City = 'London';

-- 3. Sort customers alphabetically
SELECT *
FROM Customers
ORDER BY CustomerName ASC;

-- 4. Count total customers
SELECT COUNT(*)
FROM Customers;

-- 5. Count customers by country
SELECT Country, COUNT(*) AS TotalCustomers
FROM Customers
GROUP BY Country
ORDER BY TotalCustomers DESC;

-- 6. Find countries with more than 10 customers
SELECT Country, COUNT(*) AS TotalCustomers
FROM Customers
GROUP BY Country
HAVING COUNT(*) > 10;

-- 7. Combine customers and orders
SELECT Customers.CustomerName,
       Orders.OrderDate
FROM Customers
INNER JOIN Orders
ON Customers.CustomerID = Orders.CustomerID;

-- 8. Count orders by customer
SELECT Customers.CustomerName,
       COUNT(Orders.OrderID) AS TotalOrders
FROM Customers
INNER JOIN Orders
ON Customers.CustomerID = Orders.CustomerID
GROUP BY Customers.CustomerName
ORDER BY TotalOrders DESC;
-- 9. Find customers with no orders

SELECT Customers.CustomerName
FROM Customers
LEFT JOIN Orders
ON Customers.CustomerID = Orders.CustomerID
WHERE Orders.OrderID IS NULL;
-- 10. Find the top 5 customers by number of orders

SELECT Customers.CustomerName,
       COUNT(Orders.OrderID) AS TotalOrders
FROM Customers
INNER JOIN Orders
ON Customers.CustomerID = Orders.CustomerID
GROUP BY Customers.CustomerName
ORDER BY TotalOrders DESC
LIMIT 5;
-- 11. Find customers with more than 5 orders

SELECT Customers.CustomerName,
       COUNT(Orders.OrderID) AS TotalOrders
FROM Customers
INNER JOIN Orders
ON Customers.CustomerID = Orders.CustomerID
GROUP BY Customers.CustomerName
HAVING COUNT(Orders.OrderID) > 5
ORDER BY TotalOrders DESC;
-- 12. Find customers with exactly 1 order

SELECT Customers.CustomerName,
       COUNT(Orders.OrderID) AS TotalOrders
FROM Customers
INNER JOIN Orders
ON Customers.CustomerID = Orders.CustomerID
GROUP BY Customers.CustomerName
HAVING COUNT(Orders.OrderID) = 1;

