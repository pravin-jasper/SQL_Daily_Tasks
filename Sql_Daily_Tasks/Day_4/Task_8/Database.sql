-- DAY 8: SQL REAL-TIME BUSINESS SCENARIOS

-- 1. CREATE TABLES

DROP TABLE IF EXISTS Payments;
DROP TABLE IF EXISTS Orders;
DROP TABLE IF EXISTS Products;
DROP TABLE IF EXISTS Customers;

CREATE TABLE Customers (
    CustomerID INT PRIMARY KEY,
    CustomerName VARCHAR(50),
    City VARCHAR(50),
    RegistrationDate DATE
);

CREATE TABLE Products (
    ProductID INT PRIMARY KEY,
    ProductName VARCHAR(50),
    Category VARCHAR(50),
    Price DECIMAL(10,2),
    Stock INT
);

CREATE TABLE Orders (
    OrderID INT PRIMARY KEY,
    CustomerID INT,
    ProductID INT,
    Quantity INT,
    OrderDate DATE,
    Status VARCHAR(30),
    FOREIGN KEY (CustomerID) REFERENCES Customers(CustomerID),
    FOREIGN KEY (ProductID) REFERENCES Products(ProductID)
);

CREATE TABLE Payments (
    PaymentID INT PRIMARY KEY,
    OrderID INT,
    PaymentAmount DECIMAL(10,2),
    PaymentDate DATE,
    PaymentStatus VARCHAR(30),
    FOREIGN KEY (OrderID) REFERENCES Orders(OrderID)
);

-- 2. INSERT CUSTOMERS

INSERT INTO Customers VALUES
(1, 'Arun', 'Chennai', '2023-01-10'),
(2, 'Bala', 'Bangalore', '2023-03-15'),
(3, 'Charan', 'Hyderabad', '2023-05-20'),
(4, 'Deepa', 'Chennai', '2023-07-01'),
(5, 'Ezhil', 'Mumbai', '2024-01-12'),
(6, 'Farhan', 'Delhi', '2024-02-18'),
(7, 'Gokul', 'Chennai', '2024-04-25'),
(8, 'Hari', 'Bangalore', '2024-06-10'),
(9, 'Indhu', 'Coimbatore', '2024-08-05'),
(10, 'Jagan', 'Hyderabad', '2024-10-15');

-- 3. INSERT PRODUCTS

INSERT INTO Products VALUES
(101, 'Laptop', 'Electronics', 55000, 10),
(102, 'Mobile', 'Electronics', 25000, 20),
(103, 'Keyboard', 'Accessories', 1500, 50),
(104, 'Mouse', 'Accessories', 800, 60),
(105, 'Monitor', 'Electronics', 12000, 15),
(106, 'Chair', 'Furniture', 7000, 12),
(107, 'Table', 'Furniture', 10000, 8),
(108, 'Headphones', 'Accessories', 3000, 25),
(109, 'Printer', 'Electronics', 18000, 5),
(110, 'Webcam', 'Accessories', 2200, 30);

-- 4. INSERT ORDERS

INSERT INTO Orders VALUES
(1001, 1, 101, 1, '2025-01-05', 'Delivered'),
(1002, 2, 102, 2, '2025-01-10', 'Delivered'),
(1003, 3, 103, 3, '2025-01-15', 'Pending'),
(1004, 1, 104, 2, '2025-02-01', 'Delivered'),
(1005, 4, 105, 1, '2025-02-05', 'Cancelled'),
(1006, 5, 106, 2, '2025-02-10', 'Delivered'),
(1007, 6, 107, 1, '2025-02-15', 'Pending'),
(1008, 7, 108, 2, '2025-03-01', 'Delivered'),
(1009, 8, 109, 1, '2025-03-05', 'Delivered'),
(1010, 9, 110, 3, '2025-03-10', 'Delivered'),
(1011, 2, 101, 1, '2025-03-15', 'Pending'),
(1012, 3, 102, 1, '2025-04-01', 'Delivered'),
(1013, 4, 103, 5, '2025-04-05', 'Delivered'),
(1014, 5, 104, 4, '2025-04-10', 'Cancelled'),
(1015, 1, 105, 2, '2025-04-15', 'Delivered'),
(1016, 6, 106, 1, '2025-05-01', 'Delivered'),
(1017, 7, 107, 2, '2025-05-05', 'Pending'),
(1018, 8, 108, 1, '2025-05-10', 'Delivered'),
(1019, 9, 109, 2, '2025-05-15', 'Delivered'),
(1020, 10, 110, 2, '2025-05-20', 'Pending');

-- 5. INSERT PAYMENTS

INSERT INTO Payments VALUES
(1, 1001, 55000, '2025-01-05', 'Paid'),
(2, 1002, 50000, '2025-01-10', 'Paid'),
(3, 1003, 4500, '2025-01-15', 'Pending'),
(4, 1004, 1600, '2025-02-01', 'Paid'),
(5, 1005, 12000, '2025-02-05', 'Refunded'),
(6, 1006, 14000, '2025-02-10', 'Paid'),
(7, 1007, 10000, '2025-02-15', 'Pending'),
(8, 1008, 6000, '2025-03-01', 'Paid'),
(9, 1009, 18000, '2025-03-05', 'Paid'),
(10, 1010, 6600, '2025-03-10', 'Paid'),
(11, 1011, 55000, '2025-03-15', 'Pending'),
(12, 1012, 25000, '2025-04-01', 'Paid'),
(13, 1013, 7500, '2025-04-05', 'Paid'),
(14, 1014, 3200, '2025-04-10', 'Refunded'),
(15, 1015, 24000, '2025-04-15', 'Paid'),
(16, 1016, 7000, '2025-05-01', 'Paid'),
(17, 1017, 20000, '2025-05-05', 'Pending'),
(18, 1018, 3000, '2025-05-10', 'Paid'),
(19, 1019, 36000, '2025-05-15', 'Paid'),
(20, 1020, 4400, '2025-05-20', 'Pending');

-- ==================================================
-- DAY 8: 35 PRACTICE TASKS
-- ==================================================

-- BASIC QUERIES

-- 1. Display all customers.
SELECT *
FROM Customers;

-- 2. Display products with price greater than 10000.
SELECT *
FROM Products
WHERE Price > 10000;

-- 3. Find products with stock less than 15.
SELECT *
FROM Products
WHERE Stock < 15;

-- 4. Find customers from Chennai.
SELECT *
FROM Customers
WHERE City = 'Chennai';

-- 5. Display orders placed during March 2025.
SELECT *
FROM Orders
WHERE OrderDate >= '2025-03-01'
  AND OrderDate < '2025-04-01';

-- AGGREGATE FUNCTIONS

-- 6. Find the total number of orders.
SELECT COUNT(*) AS TotalOrders
FROM Orders;

-- 7. Find the average product price.
SELECT AVG(Price) AS AveragePrice
FROM Products;

-- 8. Find the total stock available.
SELECT SUM(Stock) AS TotalStock
FROM Products;

-- 9. Find the number of customers in each city.
SELECT City, COUNT(*) AS CustomerCount
FROM Customers
GROUP BY City;

-- 10. Find product categories having more than two products.
SELECT Category, COUNT(*) AS ProductCount
FROM Products
GROUP BY Category
HAVING COUNT(*) > 2;

-- JOINS

-- 11. Display order details with customer names.
SELECT
    O.OrderID,
    C.CustomerName,
    O.OrderDate,
    O.Status
FROM Orders O
INNER JOIN Customers C
ON O.CustomerID = C.CustomerID;

-- 12. Display order details with product names and prices.
SELECT
    O.OrderID,
    P.ProductName,
    P.Price,
    O.Quantity
FROM Orders O
INNER JOIN Products P
ON O.ProductID = P.ProductID;

-- 13. Display customer names and their total order count.
SELECT
    C.CustomerID,
    C.CustomerName,
    COUNT(O.OrderID) AS TotalOrders
FROM Customers C
LEFT JOIN Orders O
ON C.CustomerID = O.CustomerID
GROUP BY C.CustomerID, C.CustomerName;

-- 14. Find customers who have never placed an order.
SELECT C.*
FROM Customers C
LEFT JOIN Orders O
ON C.CustomerID = O.CustomerID
WHERE O.OrderID IS NULL;

-- 15. Find products that have never been ordered.
SELECT P.*
FROM Products P
LEFT JOIN Orders O
ON P.ProductID = O.ProductID
WHERE O.OrderID IS NULL;

-- BUSINESS ANALYSIS

-- 16. Calculate total order value for each order.
SELECT
    O.OrderID,
    P.ProductName,
    O.Quantity,
    P.Price,
    O.Quantity * P.Price AS OrderValue
FROM Orders O
INNER JOIN Products P
ON O.ProductID = P.ProductID;

-- 17. Find total revenue from delivered orders.
SELECT
    SUM(O.Quantity * P.Price) AS DeliveredRevenue
FROM Orders O
INNER JOIN Products P
ON O.ProductID = P.ProductID
WHERE O.Status = 'Delivered';

-- 18. Find the most expensive product.
SELECT *
FROM Products
WHERE Price = (
    SELECT MAX(Price)
    FROM Products
);

-- 19. Find the second most expensive product.
SELECT *
FROM Products
ORDER BY Price DESC
OFFSET 1 LIMIT 1;

-- 20. Find customers who placed more than one order.
SELECT
    C.CustomerName,
    COUNT(O.OrderID) AS OrderCount
FROM Customers C
INNER JOIN Orders O
ON C.CustomerID = O.CustomerID
GROUP BY C.CustomerID, C.CustomerName
HAVING COUNT(O.OrderID) > 1;

-- PAYMENT ANALYSIS

-- 21. Display orders with their payment status.
SELECT
    O.OrderID,
    C.CustomerName,
    P.PaymentAmount,
    P.PaymentStatus
FROM Orders O
INNER JOIN Customers C
ON O.CustomerID = C.CustomerID
LEFT JOIN Payments P
ON O.OrderID = P.OrderID;

-- 22. Calculate total successful payments.
SELECT SUM(PaymentAmount) AS TotalPaid
FROM Payments
WHERE PaymentStatus = 'Paid';

-- 23. Find all orders with pending payments.
SELECT
    O.OrderID,
    P.PaymentAmount,
    P.PaymentStatus
FROM Orders O
INNER JOIN Payments P
ON O.OrderID = P.OrderID
WHERE P.PaymentStatus = 'Pending';

-- 24. Find the total refunded amount.
SELECT SUM(PaymentAmount) AS TotalRefunded
FROM Payments
WHERE PaymentStatus = 'Refunded';

-- 25. Find customers whose total paid amount is greater than 30000.
SELECT
    C.CustomerName,
    SUM(P.PaymentAmount) AS TotalPaid
FROM Customers C
INNER JOIN Orders O
ON C.CustomerID = O.CustomerID
INNER JOIN Payments P
ON O.OrderID = P.OrderID
WHERE P.PaymentStatus = 'Paid'
GROUP BY C.CustomerID, C.CustomerName
HAVING SUM(P.PaymentAmount) > 30000;

-- CASE STATEMENT

-- 26. Categorize products based on price.
SELECT
    ProductName,
    Price,
    CASE
        WHEN Price >= 30000 THEN 'Expensive'
        WHEN Price >= 10000 THEN 'Medium'
        ELSE 'Affordable'
    END AS PriceCategory
FROM Products;

-- 27. Categorize stock availability.
SELECT
    ProductName,
    Stock,
    CASE
        WHEN Stock = 0 THEN 'Out of Stock'
        WHEN Stock <= 10 THEN 'Low Stock'
        ELSE 'Available'
    END AS StockStatus
FROM Products;

-- SUBQUERIES AND CTE

-- 28. Find products priced above the average product price.
SELECT *
FROM Products
WHERE Price > (
    SELECT AVG(Price)
    FROM Products
);

-- 29. Find customers who have placed at least one delivered order.
SELECT *
FROM Customers C
WHERE EXISTS (
    SELECT 1
    FROM Orders O
    WHERE O.CustomerID = C.CustomerID
      AND O.Status = 'Delivered'
);

-- 30. Calculate total sales value category-wise using a CTE.
WITH CategorySales AS (
    SELECT
        P.Category,
        SUM(O.Quantity * P.Price) AS TotalSales
    FROM Products P
    INNER JOIN Orders O
    ON P.ProductID = O.ProductID
    WHERE O.Status = 'Delivered'
    GROUP BY P.Category
)
SELECT *
FROM CategorySales
ORDER BY TotalSales DESC;

-- WINDOW FUNCTIONS

-- 31. Rank products based on price.
SELECT
    ProductName,
    Price,
    RANK() OVER (ORDER BY Price DESC) AS PriceRank
FROM Products;

-- 32. Rank customers based on their total order value.
WITH CustomerTotals AS (
    SELECT
        C.CustomerID,
        C.CustomerName,
        SUM(O.Quantity * P.Price) AS TotalOrderValue
    FROM Customers C
    INNER JOIN Orders O
    ON C.CustomerID = O.CustomerID
    INNER JOIN Products P
    ON O.ProductID = P.ProductID
    GROUP BY C.CustomerID, C.CustomerName
)
SELECT
    CustomerName,
    TotalOrderValue,
    DENSE_RANK() OVER (
        ORDER BY TotalOrderValue DESC
    ) AS CustomerRank
FROM CustomerTotals;

-- 33. Find the previous order date for each customer.
SELECT
    CustomerID,
    OrderID,
    OrderDate,
    LAG(OrderDate) OVER (
        PARTITION BY CustomerID
        ORDER BY OrderDate
    ) AS PreviousOrderDate
FROM Orders;

-- ADVANCED INTERVIEW QUESTIONS

-- 34. Find the top two highest-value orders.
WITH OrderValues AS (
    SELECT
        O.OrderID,
        C.CustomerName,
        O.Quantity * P.Price AS OrderValue,
        DENSE_RANK() OVER (
            ORDER BY O.Quantity * P.Price DESC
        ) AS OrderRank
    FROM Orders O
    INNER JOIN Customers C
    ON O.CustomerID = C.CustomerID
    INNER JOIN Products P
    ON O.ProductID = P.ProductID
)
SELECT OrderID, CustomerName, OrderValue
FROM OrderValues
WHERE OrderRank <= 2;

-- 35. Find each customer's latest order.
WITH LatestOrders AS (
    SELECT
        O.OrderID,
        O.CustomerID,
        O.OrderDate,
        O.Status,
        ROW_NUMBER() OVER (
            PARTITION BY O.CustomerID
            ORDER BY O.OrderDate DESC, O.OrderID DESC
        ) AS RowNum
    FROM Orders O
)
SELECT
    C.CustomerName,
    L.OrderID,
    L.OrderDate,
    L.Status
FROM LatestOrders L
INNER JOIN Customers C
ON L.CustomerID = C.CustomerID
WHERE L.RowNum = 1;

