-- DAY 12: HOTEL AND RESERVATION MANAGEMENT

-- 1. DROP EXISTING TABLES
DROP TABLE IF EXISTS Payments;
DROP TABLE IF EXISTS Reservations;
DROP TABLE IF EXISTS Rooms;
DROP TABLE IF EXISTS RoomTypes;
DROP TABLE IF EXISTS Hotels;
DROP TABLE IF EXISTS Guests;

-- ============================================================
-- 2. CREATE TABLES
-- ============================================================

CREATE TABLE Hotels (
    hotel_id INT PRIMARY KEY,
    hotel_name VARCHAR(100),
    city VARCHAR(50),
    star_rating INT
);

CREATE TABLE Guests (
    guest_id INT PRIMARY KEY,
    guest_name VARCHAR(100),
    email VARCHAR(100),
    city VARCHAR(50),
    registration_date DATE
);

CREATE TABLE RoomTypes (
    room_type_id INT PRIMARY KEY,
    type_name VARCHAR(50),
    base_price NUMERIC(10,2)
);

CREATE TABLE Rooms (
    room_id INT PRIMARY KEY,
    hotel_id INT REFERENCES Hotels(hotel_id),
    room_type_id INT REFERENCES RoomTypes(room_type_id),
    room_number VARCHAR(10),
    room_status VARCHAR(20)
);

CREATE TABLE Reservations (
    reservation_id INT PRIMARY KEY,
    guest_id INT REFERENCES Guests(guest_id),
    room_id INT REFERENCES Rooms(room_id),
    check_in DATE,
    check_out DATE,
    booking_date DATE,
    booking_status VARCHAR(20)
);

CREATE TABLE Payments (
    payment_id INT PRIMARY KEY,
    reservation_id INT REFERENCES Reservations(reservation_id),
    payment_date DATE,
    amount NUMERIC(10,2),
    payment_method VARCHAR(30),
    payment_status VARCHAR(20)
);

-- ============================================================
-- 3. INSERT SAMPLE DATA
-- ============================================================

INSERT INTO Hotels VALUES
(1, 'Grand Palace', 'Chennai', 5),
(2, 'Ocean View', 'Goa', 4),
(3, 'City Comfort', 'Bangalore', 3),
(4, 'Royal Stay', 'Mumbai', 5),
(5, 'Green Valley', 'Ooty', 4);

INSERT INTO Guests VALUES
(1, 'Arun Kumar', 'arun@gmail.com', 'Chennai', '2025-01-10'),
(2, 'Priya Sharma', 'priya@gmail.com', 'Mumbai', '2025-02-15'),
(3, 'Rahul Das', 'rahul@gmail.com', 'Kolkata', '2025-03-20'),
(4, 'Sneha Roy', 'sneha@gmail.com', 'Bangalore', '2025-04-05'),
(5, 'Vikram Singh', 'vikram@gmail.com', 'Delhi', '2025-05-12'),
(6, 'Meena Joseph', 'meena@gmail.com', 'Chennai', '2025-06-18'),
(7, 'Karan Patel', 'karan@gmail.com', 'Ahmedabad', '2025-07-22'),
(8, 'Divya Nair', 'divya@gmail.com', 'Kochi', '2025-08-01');

INSERT INTO RoomTypes VALUES
(1, 'Standard', 2000),
(2, 'Deluxe', 3500),
(3, 'Suite', 6000),
(4, 'Presidential', 10000);

INSERT INTO Rooms VALUES
(101, 1, 1, '101', 'Available'),
(102, 1, 2, '102', 'Occupied'),
(103, 1, 3, '103', 'Available'),
(104, 2, 1, '201', 'Available'),
(105, 2, 2, '202', 'Occupied'),
(106, 2, 3, '203', 'Available'),
(107, 3, 1, '301', 'Available'),
(108, 3, 2, '302', 'Maintenance'),
(109, 4, 3, '401', 'Occupied'),
(110, 4, 4, '402', 'Available'),
(111, 5, 1, '501', 'Available'),
(112, 5, 2, '502', 'Available');

INSERT INTO Reservations VALUES
(1001, 1, 102, '2026-01-05', '2026-01-08', '2025-12-20', 'Completed'),
(1002, 2, 105, '2026-01-10', '2026-01-13', '2025-12-25', 'Completed'),
(1003, 3, 109, '2026-02-01', '2026-02-05', '2026-01-10', 'Completed'),
(1004, 4, 101, '2026-02-10', '2026-02-12', '2026-01-20', 'Completed'),
(1005, 5, 104, '2026-03-01', '2026-03-04', '2026-02-01', 'Confirmed'),
(1006, 1, 103, '2026-03-05', '2026-03-08', '2026-02-15', 'Confirmed'),
(1007, 6, 107, '2026-03-10', '2026-03-12', '2026-02-20', 'Cancelled'),
(1008, 7, 110, '2026-04-01', '2026-04-05', '2026-03-01', 'Confirmed'),
(1009, 8, 111, '2026-04-10', '2026-04-12', '2026-03-15', 'Pending'),
(1010, 2, 106, '2026-04-15', '2026-04-18', '2026-03-20', 'Confirmed'),
(1011, 3, 108, '2026-05-01', '2026-05-03', '2026-04-01', 'Cancelled'),
(1012, 4, 112, '2026-05-10', '2026-05-14', '2026-04-10', 'Confirmed'),
(1013, 5, 101, '2026-06-01', '2026-06-03', '2026-05-01', 'Pending');

INSERT INTO Payments VALUES
(1, 1001, '2026-01-05', 6000, 'Credit Card', 'Paid'),
(2, 1002, '2026-01-10', 10500, 'UPI', 'Paid'),
(3, 1003, '2026-02-01', 24000, 'Credit Card', 'Paid'),
(4, 1004, '2026-02-10', 4000, 'Cash', 'Paid'),
(5, 1005, '2026-03-01', 6000, 'UPI', 'Paid'),
(6, 1006, '2026-03-05', 10500, 'Debit Card', 'Paid'),
(7, 1007, '2026-03-10', 2000, 'UPI', 'Refunded'),
(8, 1008, '2026-04-01', 40000, 'Credit Card', 'Paid'),
(9, 1009, '2026-04-10', 2000, 'Cash', 'Pending'),
(10, 1010, '2026-04-15', 18000, 'UPI', 'Paid'),
(11, 1011, '2026-05-01', 3500, 'Debit Card', 'Refunded'),
(12, 1012, '2026-05-10', 14000, 'Credit Card', 'Paid');

-- ============================================================
-- 4. SQL INTERVIEW TASKS AND SOLUTIONS
-- ============================================================

-- BASIC QUERIES

-- 1. Display all hotels.
SELECT * FROM Hotels;

-- 2. Display hotels located in Chennai.
SELECT *
FROM Hotels
WHERE city = 'Chennai';

-- 3. Find hotels with a star rating of 4 or above.
SELECT *
FROM Hotels
WHERE star_rating >= 4;

-- 4. Display guests registered after March 1, 2025.
SELECT *
FROM Guests
WHERE registration_date > '2025-03-01';

-- 5. Find rooms that are currently available.
SELECT *
FROM Rooms
WHERE room_status = 'Available';

-- AGGREGATE FUNCTIONS

-- 6. Count the total number of hotels.
SELECT COUNT(*) AS total_hotels
FROM Hotels;

-- 7. Find the average room price.
SELECT AVG(base_price) AS average_room_price
FROM RoomTypes;

-- 8. Find the highest and lowest room prices.
SELECT
    MAX(base_price) AS highest_price,
    MIN(base_price) AS lowest_price
FROM RoomTypes;

-- 9. Count rooms in each hotel.
SELECT
    hotel_id,
    COUNT(*) AS total_rooms
FROM Rooms
GROUP BY hotel_id;

-- 10. Find the total amount of successful payments.
SELECT SUM(amount) AS total_successful_payments
FROM Payments
WHERE payment_status = 'Paid';

-- JOINS

-- 11. Display guest names with their reservation details.
SELECT
    g.guest_name,
    r.reservation_id,
    r.check_in,
    r.check_out,
    r.booking_status
FROM Guests g
JOIN Reservations r
    ON g.guest_id = r.guest_id;

-- 12. Display hotel names with their room numbers.
SELECT
    h.hotel_name,
    rm.room_number
FROM Hotels h
JOIN Rooms rm
    ON h.hotel_id = rm.hotel_id;

-- 13. Display hotel name, room number, and room type.
SELECT
    h.hotel_name,
    rm.room_number,
    rt.type_name
FROM Hotels h
JOIN Rooms rm
    ON h.hotel_id = rm.hotel_id
JOIN RoomTypes rt
    ON rm.room_type_id = rt.room_type_id;

-- 14. Display guest name, reservation ID, and payment amount.
SELECT
    g.guest_name,
    r.reservation_id,
    p.amount
FROM Guests g
JOIN Reservations r
    ON g.guest_id = r.guest_id
JOIN Payments p
    ON r.reservation_id = p.reservation_id;

-- 15. Find all guests who have made reservations.
SELECT DISTINCT
    g.guest_id,
    g.guest_name
FROM Guests g
JOIN Reservations r
    ON g.guest_id = r.guest_id;

-- GROUP BY AND HAVING

-- 16. Find the number of reservations made by each guest.
SELECT
    g.guest_name,
    COUNT(r.reservation_id) AS total_reservations
FROM Guests g
LEFT JOIN Reservations r
    ON g.guest_id = r.guest_id
GROUP BY g.guest_id, g.guest_name;

-- 17. Find hotels having more than two rooms.
SELECT
    h.hotel_name,
    COUNT(rm.room_id) AS total_rooms
FROM Hotels h
JOIN Rooms rm
    ON h.hotel_id = rm.hotel_id
GROUP BY h.hotel_id, h.hotel_name
HAVING COUNT(rm.room_id) > 2;

-- 18. Find the total successful payment amount for each payment method.
SELECT
    payment_method,
    SUM(amount) AS total_amount
FROM Payments
WHERE payment_status = 'Paid'
GROUP BY payment_method;

-- 19. Find guests who have made more than one reservation.
SELECT
    g.guest_name,
    COUNT(r.reservation_id) AS reservation_count
FROM Guests g
JOIN Reservations r
    ON g.guest_id = r.guest_id
GROUP BY g.guest_id, g.guest_name
HAVING COUNT(r.reservation_id) > 1;

-- 20. Find the number of reservations for each booking status.
SELECT
    booking_status,
    COUNT(*) AS total_reservations
FROM Reservations
GROUP BY booking_status;

-- SUBQUERIES

-- 21. Find room types with prices greater than the average room price.
SELECT *
FROM RoomTypes
WHERE base_price > (
    SELECT AVG(base_price)
    FROM RoomTypes
);

-- 22. Find guests who have never made a reservation.
SELECT *
FROM Guests g
WHERE NOT EXISTS (
    SELECT 1
    FROM Reservations r
    WHERE r.guest_id = g.guest_id
);

-- 23. Find the guest who made the maximum number of reservations.
SELECT
    g.guest_name,
    COUNT(r.reservation_id) AS total_reservations
FROM Guests g
JOIN Reservations r
    ON g.guest_id = r.guest_id
GROUP BY g.guest_id, g.guest_name
ORDER BY total_reservations DESC
LIMIT 1;

-- 24. Find reservations whose payment amount is greater than
-- the average payment amount.
SELECT *
FROM Reservations r
WHERE EXISTS (
    SELECT 1
    FROM Payments p
    WHERE p.reservation_id = r.reservation_id
      AND p.amount > (
          SELECT AVG(amount)
          FROM Payments
      )
);

-- 25. Find hotels that have at least one presidential room.
SELECT *
FROM Hotels h
WHERE EXISTS (
    SELECT 1
    FROM Rooms rm
    JOIN RoomTypes rt
        ON rm.room_type_id = rt.room_type_id
    WHERE rm.hotel_id = h.hotel_id
      AND rt.type_name = 'Presidential'
);

-- CASE EXPRESSIONS AND CTEs

-- 26. Categorize hotels based on their star rating.
SELECT
    hotel_name,
    star_rating,
    CASE
        WHEN star_rating = 5 THEN 'Luxury'
        WHEN star_rating = 4 THEN 'Premium'
        WHEN star_rating = 3 THEN 'Standard'
        ELSE 'Budget'
    END AS hotel_category
FROM Hotels;

-- 27. Categorize reservations based on their booking status.
SELECT
    reservation_id,
    booking_status,
    CASE
        WHEN booking_status = 'Completed' THEN 'Finished'
        WHEN booking_status = 'Confirmed' THEN 'Upcoming'
        WHEN booking_status = 'Cancelled' THEN 'Cancelled'
        ELSE 'Awaiting Confirmation'
    END AS reservation_category
FROM Reservations;

-- 28. Use a CTE to find total revenue by hotel.
WITH HotelRevenue AS (
    SELECT
        h.hotel_id,
        h.hotel_name,
        SUM(p.amount) AS total_revenue
    FROM Hotels h
    JOIN Rooms rm
        ON h.hotel_id = rm.hotel_id
    JOIN Reservations r
        ON rm.room_id = r.room_id
    JOIN Payments p
        ON r.reservation_id = p.reservation_id
    WHERE p.payment_status = 'Paid'
    GROUP BY h.hotel_id, h.hotel_name
)
SELECT *
FROM HotelRevenue
ORDER BY total_revenue DESC;

-- 29. Find reservations with a stay duration greater than two days.
SELECT
    reservation_id,
    check_in,
    check_out,
    check_out - check_in AS stay_days
FROM Reservations
WHERE check_out - check_in > 2;

-- 30. Find the total number of rooms in each room type.
SELECT
    rt.type_name,
    COUNT(rm.room_id) AS total_rooms
FROM RoomTypes rt
LEFT JOIN Rooms rm
    ON rt.room_type_id = rm.room_type_id
GROUP BY rt.room_type_id, rt.type_name;

-- WINDOW FUNCTIONS

-- 31. Rank hotels based on their number of rooms.
SELECT
    h.hotel_name,
    COUNT(rm.room_id) AS total_rooms,
    RANK() OVER (
        ORDER BY COUNT(rm.room_id) DESC
    ) AS hotel_rank
FROM Hotels h
LEFT JOIN Rooms rm
    ON h.hotel_id = rm.hotel_id
GROUP BY h.hotel_id, h.hotel_name;

-- 32. Find the latest reservation for each guest.
WITH RankedReservations AS (
    SELECT
        g.guest_name,
        r.reservation_id,
        r.booking_date,
        ROW_NUMBER() OVER (
            PARTITION BY g.guest_id
            ORDER BY r.booking_date DESC, r.reservation_id DESC
        ) AS row_num
    FROM Guests g
    JOIN Reservations r
        ON g.guest_id = r.guest_id
)
SELECT *
FROM RankedReservations
WHERE row_num = 1;

-- 33. Calculate a running total of successful payments.
SELECT
    payment_id,
    payment_date,
    amount,
    SUM(amount) OVER (
        ORDER BY payment_date, payment_id
    ) AS running_total
FROM Payments
WHERE payment_status = 'Paid';

-- 34. Compare each payment with the previous payment.
SELECT
    payment_id,
    payment_date,
    amount,
    LAG(amount) OVER (
        ORDER BY payment_date, payment_id
    ) AS previous_payment
FROM Payments;

-- 35. Find the second-highest room price.
WITH RankedPrices AS (
    SELECT
        type_name,
        base_price,
        DENSE_RANK() OVER (
            ORDER BY base_price DESC
        ) AS price_rank
    FROM RoomTypes
)
SELECT *
FROM RankedPrices
WHERE price_rank = 2;

-- ADVANCED INTERVIEW QUESTIONS

-- 36. Find the top two guests by reservation count.
WITH GuestCounts AS (
    SELECT
        g.guest_id,
        g.guest_name,
        COUNT(r.reservation_id) AS total_reservations
    FROM Guests g
    JOIN Reservations r
        ON g.guest_id = r.guest_id
    GROUP BY g.guest_id, g.guest_name
),
GuestRanks AS (
    SELECT
        *,
        DENSE_RANK() OVER (
            ORDER BY total_reservations DESC
        ) AS guest_rank
    FROM GuestCounts
)
SELECT *
FROM GuestRanks
WHERE guest_rank <= 2;

-- 37. Calculate total paid revenue by month.
SELECT
    DATE_TRUNC('month', payment_date)::DATE AS payment_month,
    SUM(amount) AS monthly_revenue
FROM Payments
WHERE payment_status = 'Paid'
GROUP BY DATE_TRUNC('month', payment_date)
ORDER BY payment_month;

-- 38. Find rooms that have never been reserved.
SELECT
    rm.room_id,
    rm.room_number,
    h.hotel_name
FROM Rooms rm
JOIN Hotels h
    ON rm.hotel_id = h.hotel_id
LEFT JOIN Reservations r
    ON rm.room_id = r.room_id
WHERE r.reservation_id IS NULL;

-- 39. Calculate the payment collection percentage
-- for each reservation.
SELECT
    r.reservation_id,
    COALESCE(
        SUM(p.amount) FILTER (
            WHERE p.payment_status = 'Paid'
        ),
        0
    ) AS collected_amount,
    COALESCE(
        SUM(p.amount) FILTER (
            WHERE p.payment_status = 'Paid'
        ) * 100.0
        / NULLIF(SUM(p.amount), 0),
        0
    ) AS collection_percentage
FROM Reservations r
LEFT JOIN Payments p
    ON r.reservation_id = p.reservation_id
GROUP BY r.reservation_id;

-- 40. Find the highest-revenue hotel using successful payments.
WITH HotelRevenue AS (
    SELECT
        h.hotel_id,
        h.hotel_name,
        SUM(p.amount) AS total_revenue
    FROM Hotels h
    JOIN Rooms rm
        ON h.hotel_id = rm.hotel_id
    JOIN Reservations r
        ON rm.room_id = r.room_id
    JOIN Payments p
        ON r.reservation_id = p.reservation_id
    WHERE p.payment_status = 'Paid'
    GROUP BY h.hotel_id, h.hotel_name
),
RevenueRanking AS (
    SELECT
        *,
        DENSE_RANK() OVER (
            ORDER BY total_revenue DESC
        ) AS revenue_rank
    FROM HotelRevenue
)
SELECT *
FROM RevenueRanking
WHERE revenue_rank = 1;

