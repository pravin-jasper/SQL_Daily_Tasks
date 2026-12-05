-- DAY 7: ADVANCED SQL PRACTICE

-- 1. CREATE TABLES

DROP TABLE IF EXISTS Sales;
DROP TABLE IF EXISTS Employees;
DROP TABLE IF EXISTS Departments;

CREATE TABLE Departments (
    DeptID INT PRIMARY KEY,
    DeptName VARCHAR(50)
);

CREATE TABLE Employees (
    EmpID INT PRIMARY KEY,
    EmpName VARCHAR(50),
    ManagerID INT,
    DeptID INT,
    Salary DECIMAL(10,2),
    JoiningDate DATE,
    City VARCHAR(50),
    FOREIGN KEY (DeptID) REFERENCES Departments(DeptID)
);

CREATE TABLE Sales (
    SaleID INT PRIMARY KEY,
    EmpID INT,
    SaleAmount DECIMAL(10,2),
    SaleDate DATE,
    FOREIGN KEY (EmpID) REFERENCES Employees(EmpID)
);

-- 2. INSERT DEPARTMENTS

INSERT INTO Departments VALUES
(1, 'IT'),
(2, 'HR'),
(3, 'Finance'),
(4, 'Sales'),
(5, 'Marketing');

-- 3. INSERT EMPLOYEES

INSERT INTO Employees VALUES
(101, 'Arun', NULL, 1, 75000, '2020-01-15', 'Chennai'),
(102, 'Bala', 101, 1, 55000, '2021-03-10', 'Bangalore'),
(103, 'Charan', 101, 1, 65000, '2019-06-20', 'Chennai'),
(104, 'Deepa', NULL, 2, 60000, '2018-04-12', 'Hyderabad'),
(105, 'Ezhil', 104, 2, 40000, '2022-08-01', 'Chennai'),
(106, 'Farhan', NULL, 3, 80000, '2017-02-18', 'Mumbai'),
(107, 'Gokul', 106, 3, 50000, '2021-11-25', 'Chennai'),
(108, 'Hari', NULL, 4, 70000, '2019-09-15', 'Bangalore'),
(109, 'Indhu', 108, 4, 45000, '2023-01-05', 'Chennai'),
(110, 'Jagan', 108, 4, 48000, '2022-05-17', 'Hyderabad'),
(111, 'Karthik', NULL, 1, 90000, '2016-07-30', 'Mumbai'),
(112, 'Lakshmi', NULL, 2, 52000, '2020-12-11', 'Chennai'),
(113, 'Manoj', NULL, 5, 58000, '2021-06-01', 'Delhi'),
(114, 'Nisha', 113, 5, 42000, '2023-03-22', 'Chennai'),
(115, 'Praveen', NULL, NULL, 35000, '2024-01-10', 'Coimbatore');

-- 4. INSERT SALES

INSERT INTO Sales VALUES
(1, 101, 15000, '2025-01-10'),
(2, 102, 12000, '2025-01-12'),
(3, 103, 18000, '2025-01-15'),
(4, 105, 9000, '2025-01-20'),
(5, 107, 11000, '2025-02-01'),
(6, 108, 25000, '2025-02-05'),
(7, 109, 14000, '2025-02-10'),
(8, 110, 16000, '2025-02-15'),
(9, 101, 20000, '2025-03-01'),
(10, 103, 17000, '2025-03-05'),
(11, 108, 30000, '2025-03-10'),
(12, 113, 13000, '2025-03-15'),
(13, 114, 8000, '2025-03-20'),
(14, 106, 22000, '2025-04-01'),
(15, 102, 10000, '2025-04-05');

-- ============================================
-- DAY 7: 30 SQL PRACTICE TASKS
-- ============================================

-- BASIC QUERIES

-- 1. Display all employees.
SELECT * FROM Employees;

-- 2. Find employees earning more than 50000.
SELECT *
FROM Employees
WHERE Salary > 50000;

-- 3. Display employees who joined after 2021.
SELECT *
FROM Employees
WHERE JoiningDate >= '2022-01-01';

-- 4. Find employees whose names start with A.
SELECT *
FROM Employees
WHERE EmpName LIKE 'A%';

-- 5. Display the third highest distinct salary.
SELECT DISTINCT Salary
FROM Employees
ORDER BY Salary DESC
OFFSET 2 LIMIT 1;

-- AGGREGATE FUNCTIONS

-- 6. Find total salary paid to employees.
SELECT SUM(Salary) AS TotalSalary
FROM Employees;

-- 7. Find average salary department-wise.
SELECT DeptID, AVG(Salary) AS AverageSalary
FROM Employees
GROUP BY DeptID;

-- 8. Find departments having more than two employees.
SELECT DeptID, COUNT(*) AS EmployeeCount
FROM Employees
GROUP BY DeptID
HAVING COUNT(*) > 2;

-- 9. Find the highest salary in each department.
SELECT DeptID, MAX(Salary) AS HighestSalary
FROM Employees
GROUP BY DeptID;

-- 10. Count employees city-wise.
SELECT City, COUNT(*) AS EmployeeCount
FROM Employees
GROUP BY City
ORDER BY EmployeeCount DESC;

-- JOINS

-- 11. Display employee names with department names.
SELECT E.EmpName, D.DeptName
FROM Employees E
INNER JOIN Departments D
ON E.DeptID = D.DeptID;

-- 12. Display all employees, including those without departments.
SELECT E.EmpName, D.DeptName
FROM Employees E
LEFT JOIN Departments D
ON E.DeptID = D.DeptID;

-- 13. Display departments with no employees.
SELECT D.DeptID, D.DeptName
FROM Departments D
LEFT JOIN Employees E
ON D.DeptID = E.DeptID
WHERE E.EmpID IS NULL;

-- 14. Display employee names and their manager names.
SELECT
    E.EmpName AS EmployeeName,
    M.EmpName AS ManagerName
FROM Employees E
LEFT JOIN Employees M
ON E.ManagerID = M.EmpID;

-- 15. Find employees earning more than their department's average salary.
SELECT E.EmpName, E.Salary, E.DeptID
FROM Employees E
WHERE E.Salary > (
    SELECT AVG(E2.Salary)
    FROM Employees E2
    WHERE E2.DeptID = E.DeptID
);

-- CASE AND SUBQUERIES

-- 16. Categorize employees based on salary.
SELECT EmpName, Salary,
    CASE
        WHEN Salary >= 80000 THEN 'High Salary'
        WHEN Salary >= 50000 THEN 'Medium Salary'
        ELSE 'Low Salary'
    END AS SalaryCategory
FROM Employees;

-- 17. Find employees earning the maximum salary.
SELECT *
FROM Employees
WHERE Salary = (
    SELECT MAX(Salary)
    FROM Employees
);

-- 18. Find employees who do not belong to any department.
SELECT *
FROM Employees
WHERE DeptID IS NULL;

-- 19. Find employees who have made at least one sale.
SELECT E.EmpID, E.EmpName
FROM Employees E
WHERE EXISTS (
    SELECT 1
    FROM Sales S
    WHERE S.EmpID = E.EmpID
);

-- 20. Find employees who have never made a sale.
SELECT E.EmpID, E.EmpName
FROM Employees E
WHERE NOT EXISTS (
    SELECT 1
    FROM Sales S
    WHERE S.EmpID = E.EmpID
);

-- SALES ANALYSIS

-- 21. Find total sales made by each employee.
SELECT
    E.EmpID,
    E.EmpName,
    COALESCE(SUM(S.SaleAmount), 0) AS TotalSales
FROM Employees E
LEFT JOIN Sales S
ON E.EmpID = S.EmpID
GROUP BY E.EmpID, E.EmpName;

-- 22. Find employees whose total sales exceed 30000.
SELECT
    E.EmpID,
    E.EmpName,
    SUM(S.SaleAmount) AS TotalSales
FROM Employees E
INNER JOIN Sales S
ON E.EmpID = S.EmpID
GROUP BY E.EmpID, E.EmpName
HAVING SUM(S.SaleAmount) > 30000;

-- 23. Find the highest individual sale.
SELECT *
FROM Sales
WHERE SaleAmount = (
    SELECT MAX(SaleAmount)
    FROM Sales
);

-- 24. Find total sales month-wise.
SELECT
    DATE_TRUNC('month', SaleDate)::DATE AS SalesMonth,
    SUM(SaleAmount) AS MonthlySales
FROM Sales
GROUP BY DATE_TRUNC('month', SaleDate)
ORDER BY SalesMonth;

-- WINDOW FUNCTIONS

-- 25. Rank employees based on salary.
SELECT
    EmpName,
    Salary,
    RANK() OVER (ORDER BY Salary DESC) AS SalaryRank
FROM Employees;

-- 26. Find the highest-paid employee in each department.
WITH RankedEmployees AS (
    SELECT
        EmpName,
        DeptID,
        Salary,
        ROW_NUMBER() OVER (
            PARTITION BY DeptID
            ORDER BY Salary DESC, EmpID
        ) AS RowNum
    FROM Employees
    WHERE DeptID IS NOT NULL
)
SELECT EmpName, DeptID, Salary
FROM RankedEmployees
WHERE RowNum = 1;

-- 27. Calculate running total of sales.
SELECT
    SaleID,
    SaleDate,
    SaleAmount,
    SUM(SaleAmount) OVER (
        ORDER BY SaleDate, SaleID
    ) AS RunningTotal
FROM Sales;

-- 28. Find the previous sale amount for each employee.
SELECT
    EmpID,
    SaleDate,
    SaleAmount,
    LAG(SaleAmount) OVER (
        PARTITION BY EmpID
        ORDER BY SaleDate, SaleID
    ) AS PreviousSale
FROM Sales;

-- ADVANCED INTERVIEW QUESTIONS

-- 29. Find the second highest salary in each department.
WITH SalaryRanks AS (
    SELECT
        EmpName,
        DeptID,
        Salary,
        DENSE_RANK() OVER (
            PARTITION BY DeptID
            ORDER BY Salary DESC
        ) AS SalaryRank
    FROM Employees
    WHERE DeptID IS NOT NULL
)
SELECT EmpName, DeptID, Salary
FROM SalaryRanks
WHERE SalaryRank = 2;

-- 30. Find employees whose salary is greater than
-- their manager's salary.
SELECT
    E.EmpName AS EmployeeName,
    E.Salary AS EmployeeSalary,
    M.EmpName AS ManagerName,
    M.Salary AS ManagerSalary
FROM Employees E
INNER JOIN Employees M
ON E.ManagerID = M.EmpID
WHERE E.Salary > M.Salary;

