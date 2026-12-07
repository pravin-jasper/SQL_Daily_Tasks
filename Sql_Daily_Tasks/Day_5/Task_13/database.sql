-- DAY 13: LOGISTICS AND DELIVERY MANAGEMENT

-- 1. DROP EXISTING TABLES
DROP TABLE IF EXISTS DeliveryPayments;
DROP TABLE IF EXISTS Deliveries;
DROP TABLE IF EXISTS Shipments;
DROP TABLE IF EXISTS Vehicles;
DROP TABLE IF EXISTS Drivers;
DROP TABLE IF EXISTS Customers;
DROP TABLE IF EXISTS Warehouses;

-- ============================================================
-- 2. CREATE TABLES
-- ============================================================

CREATE TABLE Customers (
    customer_id INT PRIMARY KEY,
    customer_name VARCHAR(100),
    city VARCHAR(50),
    registration_date DATE
);

CREATE TABLE Warehouses (
    warehouse_id INT PRIMARY KEY,
    warehouse_name VARCHAR(100),
    city VARCHAR(50)
);

CREATE TABLE Drivers (
    driver_id INT PRIMARY KEY,
    driver_name VARCHAR(100),
    license_number VARCHAR(30),
    joining_date DATE
);

CREATE TABLE Vehicles (
    vehicle_id INT PRIMARY KEY,
    vehicle_number VARCHAR(30),
    vehicle_type VARCHAR(50),
    capacity_kg NUMERIC(10,2),
    vehicle_status VARCHAR(30)
);

CREATE TABLE Shipments (
    shipment_id INT PRIMARY KEY,
    customer_id INT REFERENCES Customers(customer_id),
    warehouse_id INT REFERENCES Warehouses(warehouse_id),
    shipment_date DATE,
    destination_city VARCHAR(50),
    weight_kg NUMERIC(10,2),
    shipment_status VARCHAR(30)
);

CREATE TABLE Deliveries (
    delivery_id INT PRIMARY KEY,
    shipment_id INT REFERENCES Shipments(shipment_id),
    driver_id INT REFERENCES Drivers(driver_id),
    vehicle_id INT REFERENCES Vehicles(vehicle_id),
    dispatch_date DATE,
    delivery_date DATE,
    delivery_status VARCHAR(30)
);

CREATE TABLE DeliveryPayments (
    payment_id INT PRIMARY KEY,
    shipment_id INT REFERENCES Shipments(shipment_id),
    payment_date DATE,
    amount NUMERIC(10,2),
    payment_method VARCHAR(30),
    payment_status VARCHAR(30)
);

-- ============================================================
-- 3. INSERT SAMPLE DATA
-- ============================================================

INSERT INTO Customers VALUES
(1, 'Arun Kumar', 'Chennai', '2025-01-10'),
(2, 'Priya Sharma', 'Mumbai', '2025-02-15'),
(3, 'Rahul Das', 'Kolkata', '2025-03-20'),
(4, 'Sneha Roy', 'Bangalore', '2025-04-05'),
(5, 'Vikram Singh', 'Delhi', '2025-05-12'),
(6, 'Meena Joseph', 'Chennai', '2025-06-18'),
(7, 'Karan Patel', 'Ahmedabad', '2025-07-22'),
(8, 'Divya Nair', 'Kochi', '2025-08-01');

INSERT INTO Warehouses VALUES
(1, 'Central Warehouse', 'Chennai'),
(2, 'Western Warehouse', 'Mumbai'),
(3, 'Eastern Warehouse', 'Kolkata'),
(4, 'Southern Warehouse', 'Bangalore'),
(5, 'Northern Warehouse', 'Delhi');

INSERT INTO Drivers VALUES
(1, 'Ramesh Kumar', 'DL1001', '2023-01-10'),
(2, 'Suresh Patel', 'DL1002', '2023-05-15'),
(3, 'Manoj Singh', 'DL1003', '2024-02-20'),
(4, 'Ajay Sharma', 'DL1004', '2024-06-12'),
(5, 'Kiran Das', 'DL1005', '2025-01-05'),
(6, 'Vijay Nair', 'DL1006', '2025-03-18');

INSERT INTO Vehicles VALUES
(1, 'TN01AB1001', 'Mini Truck', 1000, 'Available'),
(2, 'MH02CD2002', 'Heavy Truck', 5000, 'In Use'),
(3, 'KA03EF3003', 'Van', 1500, 'Available'),
(4, 'DL04GH4004', 'Heavy Truck', 7000, 'In Use'),
(5, 'WB05IJ5005', 'Mini Truck', 1200, 'Maintenance'),
(6, 'KL06KL6006', 'Van', 1800, 'Available');

INSERT INTO Shipments VALUES
(1001, 1, 1, '2026-01-05', 'Mumbai', 500, 'Delivered'),
(1002, 2, 2, '2026-01-10', 'Chennai', 1200, 'Delivered'),
(1003, 3, 3, '2026-02-01', 'Delhi', 2500, 'Delivered'),
(1004, 4, 4, '2026-02-10', 'Kochi', 700, 'Delivered'),
(1005, 5, 5, '2026-03-01', 'Mumbai', 3000, 'In Transit'),
(1006, 1, 1, '2026-03-05', 'Bangalore', 800, 'In Transit'),
(1007, 6, 4, '2026-03-10', 'Hyderabad', 400, 'Cancelled'),
(1008, 7, 2, '2026-04-01', 'Delhi', 4500, 'Delivered'),
(1009, 8, 4, '2026-04-10', 'Chennai', 600, 'Pending'),
(1010, 2, 3, '2026-04-15', 'Mumbai', 1500, 'Delivered'),
(1011, 3, 5, '2026-05-01', 'Pune', 900, 'Cancelled'),
(1012, 4, 1, '2026-05-10', 'Delhi', 2200, 'Delivered'),
(1013, 5, 2, '2026-06-01', 'Kolkata', 1100, 'Pending');

INSERT INTO Deliveries VALUES
(1, 1001, 1, 1, '2026-01-05', '2026-01-07', 'Completed'),
(2, 1002, 2, 2, '2026-01-10', '2026-01-14', 'Completed'),
(3, 1003, 3, 4, '2026-02-01', '2026-02-06', 'Completed'),
(4, 1004, 4, 3, '2026-02-10', '2026-02-12', 'Completed'),
(5, 1005, 5, 2, '2026-03-01', NULL, 'In Progress'),
(6, 1006, 1, 3, '2026-03-05', NULL, 'In Progress'),
(7, 1007, 6, 6, '2026-03-10', NULL, 'Cancelled'),
(8, 1008, 2, 4, '2026-04-01', '2026-04-05', 'Completed'),
(9, 1009, 3, 6, '2026-04-10', NULL, 'Pending'),
(10, 1010, 4, 2, '2026-04-15', '2026-04-18', 'Completed'),
(11, 1011, 5, 1, '2026-05-01', NULL, 'Cancelled'),
(12, 1012, 6, 4, '2026-05-10', '2026-05-15', 'Completed');

INSERT INTO DeliveryPayments VALUES
(1, 1001, '2026-01-07', 2500, 'UPI', 'Paid'),
(2, 1002, '2026-01-14', 5000, 'Credit Card', 'Paid'),
(3, 1003, '2026-02-06', 7500, 'Cash', 'Paid'),
(4, 1004, '2026-02-12', 3500, 'UPI', 'Paid'),
(5, 1005, '2026-03-01', 6000, 'Credit Card', 'Pending'),
(6, 1006, '2026-03-05', 3000, 'UPI', 'Paid'),
(7, 1007, '2026-03-10', 1500, 'Cash', 'Refunded'),
(8, 1008, '2026-04-05', 9000, 'Credit Card', 'Paid'),
(9, 1009, '2026-04-10', 2000, 'UPI', 'Pending'),
(10, 1010, '2026-04-18', 4500, 'Cash', 'Paid'),
(11, 1011, '2026-05-01', 2500, 'Debit Card', 'Refunded'),
(12, 1012, '2026-05-15', 6500, 'Credit Card', 'Paid');

-- ============================================================
-- 4. SQL INTERVIEW TASKS AND SOLUTIONS
-- ============================================================

-- BASIC QUERIES

-- 1. Display all customers.
SELECT * FROM Customers;

-- 2. Find customers from Chennai.
SELECT *
FROM Customers
WHERE city = 'Chennai';

-- 3. Find vehicles with a capacity greater than 1500 kg.
SELECT *
FROM Vehicles
WHERE capacity_kg > 1500;

-- 4. Find shipments with a weight greater than 1000 kg.
SELECT *
FROM Shipments
WHERE weight_kg > 1000;

-- 5. Display all shipments currently in transit.
SELECT *
FROM Shipments
WHERE shipment_status = 'In Transit';

-- AGGREGATE FUNCTIONS

-- 6. Count the total number of customers.
SELECT COUNT(*) AS total_customers
FROM Customers;

-- 7. Find the average shipment weight.
SELECT AVG(weight_kg) AS average_weight
FROM Shipments;

-- 8. Find the highest and lowest shipment weights.
SELECT
    MAX(weight_kg) AS highest_weight,
    MIN(weight_kg) AS lowest_weight
FROM Shipments;

-- 9. Count shipments by shipment status.
SELECT
    shipment_status,
    COUNT(*) AS total_shipments
FROM Shipments
GROUP BY shipment_status;

-- 10. Calculate total successful payment collections.
SELECT SUM(amount) AS total_collections
FROM DeliveryPayments
WHERE payment_status = 'Paid';

-- JOINS

-- 11. Display customer names with their shipment details.
SELECT
    c.customer_name,
    s.shipment_id,
    s.destination_city,
    s.weight_kg,
    s.shipment_status
FROM Customers c
JOIN Shipments s
    ON c.customer_id = s.customer_id;

-- 12. Display warehouse names and their shipments.
SELECT
    w.warehouse_name,
    s.shipment_id,
    s.destination_city
FROM Warehouses w
JOIN Shipments s
    ON w.warehouse_id = s.warehouse_id;

-- 13. Display driver names with their delivery details.
SELECT
    d.driver_name,
    dl.delivery_id,
    dl.shipment_id,
    dl.delivery_status
FROM Drivers d
JOIN Deliveries dl
    ON d.driver_id = dl.driver_id;

-- 14. Display vehicle numbers with their assigned drivers.
SELECT
    v.vehicle_number,
    d.driver_name,
    dl.delivery_id
FROM Deliveries dl
JOIN Vehicles v
    ON dl.vehicle_id = v.vehicle_id
JOIN Drivers d
    ON dl.driver_id = d.driver_id;

-- 15. Display customer name, shipment ID, and payment amount.
SELECT
    c.customer_name,
    s.shipment_id,
    p.amount
FROM Customers c
JOIN Shipments s
    ON c.customer_id = s.customer_id
JOIN DeliveryPayments p
    ON s.shipment_id = p.shipment_id;

-- GROUP BY AND HAVING

-- 16. Find the number of shipments made by each customer.
SELECT
    c.customer_name,
    COUNT(s.shipment_id) AS total_shipments
FROM Customers c
LEFT JOIN Shipments s
    ON c.customer_id = s.customer_id
GROUP BY c.customer_id, c.customer_name;

-- 17. Find warehouses handling more than two shipments.
SELECT
    w.warehouse_name,
    COUNT(s.shipment_id) AS total_shipments
FROM Warehouses w
JOIN Shipments s
    ON w.warehouse_id = s.warehouse_id
GROUP BY w.warehouse_id, w.warehouse_name
HAVING COUNT(s.shipment_id) > 2;

-- 18. Find total successful collections by payment method.
SELECT
    payment_method,
    SUM(amount) AS total_amount
FROM DeliveryPayments
WHERE payment_status = 'Paid'
GROUP BY payment_method;

-- 19. Find drivers who completed more than one delivery.
SELECT
    d.driver_name,
    COUNT(dl.delivery_id) AS completed_deliveries
FROM Drivers d
JOIN Deliveries dl
    ON d.driver_id = dl.driver_id
WHERE dl.delivery_status = 'Completed'
GROUP BY d.driver_id, d.driver_name
HAVING COUNT(dl.delivery_id) > 1;

-- 20. Find the average shipment weight for each destination city.
SELECT
    destination_city,
    AVG(weight_kg) AS average_weight
FROM Shipments
GROUP BY destination_city;

-- SUBQUERIES

-- 21. Find shipments heavier than the average shipment weight.
SELECT *
FROM Shipments
WHERE weight_kg > (
    SELECT AVG(weight_kg)
    FROM Shipments
);

-- 22. Find customers who have never created a shipment.
SELECT *
FROM Customers c
WHERE NOT EXISTS (
    SELECT 1
    FROM Shipments s
    WHERE s.customer_id = c.customer_id
);

-- 23. Find the customer who created the highest number of shipments.
SELECT
    c.customer_name,
    COUNT(s.shipment_id) AS total_shipments
FROM Customers c
JOIN Shipments s
    ON c.customer_id = s.customer_id
GROUP BY c.customer_id, c.customer_name
ORDER BY total_shipments DESC
LIMIT 1;

-- 24. Find shipments with payments greater than the average payment.
SELECT *
FROM Shipments s
WHERE EXISTS (
    SELECT 1
    FROM DeliveryPayments p
    WHERE p.shipment_id = s.shipment_id
      AND p.amount > (
          SELECT AVG(amount)
          FROM DeliveryPayments
      )
);

-- 25. Find drivers who have completed at least one delivery.
SELECT *
FROM Drivers d
WHERE EXISTS (
    SELECT 1
    FROM Deliveries dl
    WHERE dl.driver_id = d.driver_id
      AND dl.delivery_status = 'Completed'
);

-- CASE EXPRESSIONS AND CTEs

-- 26. Categorize shipments based on their weight.
SELECT
    shipment_id,
    weight_kg,
    CASE
        WHEN weight_kg >= 3000 THEN 'Heavy'
        WHEN weight_kg >= 1000 THEN 'Medium'
        ELSE 'Light'
    END AS weight_category
FROM Shipments;

-- 27. Categorize deliveries based on their status.
SELECT
    delivery_id,
    delivery_status,
    CASE
        WHEN delivery_status = 'Completed' THEN 'Successful'
        WHEN delivery_status = 'In Progress' THEN 'Ongoing'
        WHEN delivery_status = 'Cancelled' THEN 'Cancelled'
        ELSE 'Waiting'
    END AS delivery_category
FROM Deliveries;

-- 28. Use a CTE to calculate total revenue by destination city.
WITH CityRevenue AS (
    SELECT
        s.destination_city,
        SUM(p.amount) AS total_revenue
    FROM Shipments s
    JOIN DeliveryPayments p
        ON s.shipment_id = p.shipment_id
    WHERE p.payment_status = 'Paid'
    GROUP BY s.destination_city
)
SELECT *
FROM CityRevenue
ORDER BY total_revenue DESC;

-- 29. Calculate delivery duration in days.
SELECT
    delivery_id,
    shipment_id,
    dispatch_date,
    delivery_date,
    delivery_date - dispatch_date AS delivery_days
FROM Deliveries
WHERE delivery_date IS NOT NULL;

-- 30. Find the total vehicle capacity by vehicle type.
SELECT
    vehicle_type,
    SUM(capacity_kg) AS total_capacity
FROM Vehicles
GROUP BY vehicle_type;

-- WINDOW FUNCTIONS

-- 31. Rank drivers based on completed deliveries.
SELECT
    d.driver_name,
    COUNT(dl.delivery_id) AS completed_deliveries,
    RANK() OVER (
        ORDER BY COUNT(dl.delivery_id) DESC
    ) AS driver_rank
FROM Drivers d
LEFT JOIN Deliveries dl
    ON d.driver_id = dl.driver_id
   AND dl.delivery_status = 'Completed'
GROUP BY d.driver_id, d.driver_name;

-- 32. Find the latest shipment for each customer.
WITH RankedShipments AS (
    SELECT
        c.customer_name,
        s.shipment_id,
        s.shipment_date,
        ROW_NUMBER() OVER (
            PARTITION BY c.customer_id
            ORDER BY s.shipment_date DESC, s.shipment_id DESC
        ) AS row_num
    FROM Customers c
    JOIN Shipments s
        ON c.customer_id = s.customer_id
)
SELECT *
FROM RankedShipments
WHERE row_num = 1;

-- 33. Calculate running total of successful payments.
SELECT
    payment_id,
    payment_date,
    amount,
    SUM(amount) OVER (
        ORDER BY payment_date, payment_id
    ) AS running_total
FROM DeliveryPayments
WHERE payment_status = 'Paid';

-- 34. Compare each shipment weight with the previous shipment.
SELECT
    shipment_id,
    shipment_date,
    weight_kg,
    LAG(weight_kg) OVER (
        ORDER BY shipment_date, shipment_id
    ) AS previous_shipment_weight
FROM Shipments;

-- 35. Find the second-highest shipment weight.
WITH RankedShipments AS (
    SELECT
        shipment_id,
        weight_kg,
        DENSE_RANK() OVER (
            ORDER BY weight_kg DESC
        ) AS weight_rank
    FROM Shipments
)
SELECT *
FROM RankedShipments
WHERE weight_rank = 2;

-- ADVANCED INTERVIEW QUESTIONS

-- 36. Find the top two customers by shipment count.
WITH CustomerCounts AS (
    SELECT
        c.customer_id,
        c.customer_name,
        COUNT(s.shipment_id) AS total_shipments
    FROM Customers c
    JOIN Shipments s
        ON c.customer_id = s.customer_id
    GROUP BY c.customer_id, c.customer_name
),
CustomerRanks AS (
    SELECT
        *,
        DENSE_RANK() OVER (
            ORDER BY total_shipments DESC
        ) AS customer_rank
    FROM CustomerCounts
)
SELECT *
FROM CustomerRanks
WHERE customer_rank <= 2;

-- 37. Calculate monthly successful payment revenue.
SELECT
    DATE_TRUNC('month', payment_date)::DATE AS payment_month,
    SUM(amount) AS monthly_revenue
FROM DeliveryPayments
WHERE payment_status = 'Paid'
GROUP BY DATE_TRUNC('month', payment_date)
ORDER BY payment_month;

-- 38. Find vehicles that have never been assigned to a delivery.
SELECT
    v.vehicle_id,
    v.vehicle_number,
    v.vehicle_type
FROM Vehicles v
LEFT JOIN Deliveries dl
    ON v.vehicle_id = dl.vehicle_id
WHERE dl.delivery_id IS NULL;

-- 39. Calculate successful payment percentage for each shipment.
SELECT
    s.shipment_id,
    COALESCE(
        SUM(p.amount) FILTER (
            WHERE p.payment_status = 'Paid'
        ),
        0
    ) AS paid_amount,
    COALESCE(
        SUM(p.amount) FILTER (
            WHERE p.payment_status = 'Paid'
        ) * 100.0
        / NULLIF(SUM(p.amount), 0),
        0
    ) AS paid_percentage
FROM Shipments s
LEFT JOIN DeliveryPayments p
    ON s.shipment_id = p.shipment_id
GROUP BY s.shipment_id;

-- 40. Find the driver with the highest total completed delivery weight.
WITH DriverWeights AS (
    SELECT
        d.driver_id,
        d.driver_name,
        SUM(s.weight_kg) AS total_weight
    FROM Drivers d
    JOIN Deliveries dl
        ON d.driver_id = dl.driver_id
    JOIN Shipments s
        ON dl.shipment_id = s.shipment_id
    WHERE dl.delivery_status = 'Completed'
    GROUP BY d.driver_id, d.driver_name
),
DriverRanks AS (
    SELECT
        *,
        DENSE_RANK() OVER (
            ORDER BY total_weight DESC
        ) AS weight_rank
    FROM DriverWeights
)
SELECT *
FROM DriverRanks
WHERE weight_rank = 1;

