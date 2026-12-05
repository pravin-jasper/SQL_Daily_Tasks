-- SQL DAILY PRACTICE - DAY 6

-- TASK 1: CREATE DEPARTMENT TABLE

CREATE TABLE Departments (
    DeptID INT PRIMARY KEY,
    DeptName VARCHAR(50),
    Location VARCHAR(50)
);

-- TASK 2: CREATE EMPLOYEE TABLE

CREATE TABLE Employees (
    EmpID INT PRIMARY KEY,
    EmpName VARCHAR(50) NOT NULL,
    Salary DECIMAL(10,2),
    DeptID INT,
    ManagerID INT,
    HireDate DATE,
    Gender VARCHAR(10),
    FOREIGN KEY (DeptID) REFERENCES Departments(DeptID)
);

-- TASK 3: INSERT DEPARTMENT DATA

INSERT INTO Departments VALUES
(1, 'IT', 'Chennai'),
(2, 'HR', 'Bangalore'),
(3, 'Finance', 'Mumbai'),
(4, 'Sales', 'Delhi'),
(5, 'Marketing', 'Hyderabad'),
(6, 'Support', 'Pune');

-- TASK 4: INSERT EMPLOYEE DATA

INSERT INTO Employees VALUES
(101, 'Arun', 50000, 1, NULL, '2022-01-10', 'Male'),
(102, 'Priya', 60000, 1, 101, '2021-05-15', 'Female'),
(103, 'Rahul', 45000, 2, 101, '2023-03-20', 'Male'),
(104, 'Divya', 70000, 3, 102, '2020-07-12', 'Female'),
(105, 'Kumar', 55000, 2, 101, '2022-11-05', 'Male'),
(106, 'Sneha', 80000, 1, 102, '2019-02-18', 'Female'),
(107, 'Vijay', 40000, 4, 104, '2024-01-01', 'Male'),
(108, 'Meena', 65000, 3, 104, '2021-08-25', 'Female'),
(109, 'Ajay', 35000, 4, 107, '2023-06-10', 'Male'),
(110, 'Kavya', 75000, 5, 106, '2020-09-30', 'Female'),
(111, 'Ravi', 60000, 1, 101, '2022-04-15', 'Male'),
(112, 'Anu', 45000, 2, 105, '2023-08-20', 'Female'),
(113, 'Manoj', 90000, 3, 104, '2018-06-15', 'Male'),
(114, 'Geetha', 50000, 4, 107, '2022-12-10', 'Female'),
(115, 'Suresh', 85000, 5, 106, '2019-11-25', 'Male');


-- =====================================================
-- BASIC SQL QUERIES
-- =====================================================

-- TASK 5: DISPLAY ALL EMPLOYEES

SELECT * FROM Employees;

-- TASK 6: FIND EMPLOYEES WITH SALARY ABOVE 50000

SELECT *
FROM Employees
WHERE Salary > 50000;

-- TASK 7: FIND TOTAL EMPLOYEE COUNT

SELECT COUNT(*) AS TotalEmployees
FROM Employees;

-- TASK 8: FIND DEPARTMENT-WISE AVERAGE SALARY

SELECT
    DeptID,
    AVG(Salary) AS AverageSalary
FROM Employees
GROUP BY DeptID;

-- TASK 9: FIND DEPARTMENTS WITH MORE THAN 2 EMPLOYEES

SELECT
    DeptID,
    COUNT(*) AS EmployeeCount
FROM Employees
GROUP BY DeptID
HAVING COUNT(*) > 2;


-- =====================================================
-- JOIN PRACTICE
-- =====================================================

-- TASK 10: INNER JOIN

SELECT
    E.EmpName,
    D.DeptName
FROM Employees E
INNER JOIN Departments D
ON E.DeptID = D.DeptID;

-- TASK 11: LEFT JOIN

SELECT
    E.EmpName,
    D.DeptName
FROM Employees E
LEFT JOIN Departments D
ON E.DeptID = D.DeptID;

-- TASK 12: SELF JOIN

SELECT
    E.EmpName AS EmployeeName,
    M.EmpName AS ManagerName
FROM Employees E
LEFT JOIN Employees M
ON E.ManagerID = M.EmpID;

-- TASK 13: FIND EMPLOYEES WITHOUT MANAGERS

SELECT *
FROM Employees
WHERE ManagerID IS NULL;


-- =====================================================
-- SUBQUERY PRACTICE
-- =====================================================

-- TASK 14: SECOND-HIGHEST SALARY

SELECT MAX(Salary) AS SecondHighestSalary
FROM Employees
WHERE Salary < (
    SELECT MAX(Salary)
    FROM Employees
);

-- TASK 15: THIRD-HIGHEST SALARY

WITH SalaryRank AS (
    SELECT DISTINCT
        Salary,
        DENSE_RANK() OVER (
            ORDER BY Salary DESC
        ) AS Rnk
    FROM Employees
)
SELECT Salary
FROM SalaryRank
WHERE Rnk = 3;

-- TASK 16: EMPLOYEES ABOVE COMPANY AVERAGE

SELECT *
FROM Employees
WHERE Salary > (
    SELECT AVG(Salary)
    FROM Employees
);

-- TASK 17: EMPLOYEES ABOVE DEPARTMENT AVERAGE

SELECT *
FROM Employees E
WHERE Salary > (
    SELECT AVG(Salary)
    FROM Employees
    WHERE DeptID = E.DeptID
);

-- TASK 18: HIGHEST SALARY IN EACH DEPARTMENT

SELECT
    DeptID,
    MAX(Salary) AS HighestSalary
FROM Employees
GROUP BY DeptID;


-- =====================================================
-- WINDOW FUNCTIONS
-- =====================================================

-- TASK 19: ROW_NUMBER

SELECT
    EmpName,
    Salary,
    ROW_NUMBER() OVER (
        ORDER BY Salary DESC
    ) AS RowNum
FROM Employees;

-- TASK 20: RANK

SELECT
    EmpName,
    Salary,
    RANK() OVER (
        ORDER BY Salary DESC
    ) AS SalaryRank
FROM Employees;

-- TASK 21: DENSE_RANK

SELECT
    EmpName,
    Salary,
    DENSE_RANK() OVER (
        ORDER BY Salary DESC
    ) AS DenseRank
FROM Employees;

-- TASK 22: TOP 2 EMPLOYEES IN EACH DEPARTMENT

WITH EmployeeRank AS (
    SELECT *,
        DENSE_RANK() OVER (
            PARTITION BY DeptID
            ORDER BY Salary DESC
        ) AS Rnk
    FROM Employees
)
SELECT *
FROM EmployeeRank
WHERE Rnk <= 2;

-- TASK 23: RUNNING TOTAL

SELECT
    EmpName,
    Salary,
    SUM(Salary) OVER (
        ORDER BY EmpID
        ROWS BETWEEN UNBOUNDED PRECEDING
        AND CURRENT ROW
    ) AS RunningTotal
FROM Employees;

-- TASK 24: LAG AND LEAD

SELECT
    EmpName,
    Salary,
    LAG(Salary) OVER (ORDER BY EmpID) AS PreviousSalary,
    LEAD(Salary) OVER (ORDER BY EmpID) AS NextSalary
FROM Employees;


-- =====================================================
-- ADVANCED INTERVIEW QUERIES
-- =====================================================

-- TASK 25: FIND EMPLOYEES EARNING MORE THAN MANAGERS

SELECT
    E.EmpName AS EmployeeName,
    E.Salary AS EmployeeSalary,
    M.EmpName AS ManagerName,
    M.Salary AS ManagerSalary
FROM Employees E
INNER JOIN Employees M
ON E.ManagerID = M.EmpID
WHERE E.Salary > M.Salary;

-- TASK 26: FIND DUPLICATE SALARIES

SELECT
    Salary,
    COUNT(*) AS TotalEmployees
FROM Employees
GROUP BY Salary
HAVING COUNT(*) > 1;

-- TASK 27: FIND TOP 3 SALARIES IN THE COMPANY

WITH TopSalary AS (
    SELECT *,
        DENSE_RANK() OVER (
            ORDER BY Salary DESC
        ) AS Rnk
    FROM Employees
)
SELECT *
FROM TopSalary
WHERE Rnk <= 3;

-- TASK 28: SALARY CATEGORY USING CASE

SELECT
    EmpName,
    Salary,
    CASE
        WHEN Salary >= 80000 THEN 'High'
        WHEN Salary >= 50000 THEN 'Medium'
        ELSE 'Low'
    END AS SalaryCategory
FROM Employees;

-- TASK 29: FIND DEPARTMENT WITH HIGHEST TOTAL SALARY

SELECT
    D.DeptName,
    SUM(E.Salary) AS TotalSalary
FROM Departments D
JOIN Employees E
ON D.DeptID = E.DeptID
GROUP BY D.DeptName
ORDER BY TotalSalary DESC
FETCH FIRST 1 ROW ONLY;

-- TASK 30: FIND EMPLOYEES HIRED IN 2022

SELECT *
FROM Employees
WHERE HireDate >= '2022-01-01'
AND HireDate < '2023-01-01';

