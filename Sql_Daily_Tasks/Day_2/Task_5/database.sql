-- SQL DAILY PRACTICE - DAY 5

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
-- BASIC AND INTERMEDIATE QUERIES
-- =====================================================

-- TASK 5: DISPLAY ALL EMPLOYEES

SELECT * FROM Employees;

-- TASK 6: FIND EMPLOYEES WITH SALARY ABOVE 60000

SELECT *
FROM Employees
WHERE Salary > 60000;

-- TASK 7: FIND TOTAL, AVERAGE, MAXIMUM AND MINIMUM SALARY

SELECT
    COUNT(*) AS TotalEmployees,
    SUM(Salary) AS TotalSalary,
    AVG(Salary) AS AverageSalary,
    MAX(Salary) AS MaximumSalary,
    MIN(Salary) AS MinimumSalary
FROM Employees;

-- TASK 8: FIND DEPARTMENT-WISE EMPLOYEE COUNT

SELECT
    DeptID,
    COUNT(*) AS TotalEmployees
FROM Employees
GROUP BY DeptID;

-- TASK 9: FIND DEPARTMENTS HAVING MORE THAN 2 EMPLOYEES

SELECT
    DeptID,
    COUNT(*) AS TotalEmployees
FROM Employees
GROUP BY DeptID
HAVING COUNT(*) > 2;

-- TASK 10: FIND EMPLOYEES WHOSE NAMES START WITH S

SELECT *
FROM Employees
WHERE EmpName LIKE 'S%';


-- =====================================================
-- JOIN QUERIES
-- =====================================================

-- TASK 11: INNER JOIN

SELECT
    E.EmpName,
    D.DeptName,
    D.Location
FROM Employees E
INNER JOIN Departments D
ON E.DeptID = D.DeptID;

-- TASK 12: LEFT JOIN

SELECT
    E.EmpName,
    D.DeptName
FROM Employees E
LEFT JOIN Departments D
ON E.DeptID = D.DeptID;

-- TASK 13: RIGHT JOIN

SELECT
    E.EmpName,
    D.DeptName
FROM Employees E
RIGHT JOIN Departments D
ON E.DeptID = D.DeptID;

-- TASK 14: SELF JOIN

SELECT
    E.EmpName AS EmployeeName,
    M.EmpName AS ManagerName
FROM Employees E
LEFT JOIN Employees M
ON E.ManagerID = M.EmpID;


-- =====================================================
-- SUBQUERIES AND CTE
-- =====================================================

-- TASK 15: FIND SECOND-HIGHEST SALARY

SELECT MAX(Salary) AS SecondHighestSalary
FROM Employees
WHERE Salary < (
    SELECT MAX(Salary)
    FROM Employees
);

-- TASK 16: FIND EMPLOYEES ABOVE COMPANY AVERAGE

SELECT *
FROM Employees
WHERE Salary > (
    SELECT AVG(Salary)
    FROM Employees
);

-- TASK 17: FIND EMPLOYEES ABOVE DEPARTMENT AVERAGE

SELECT *
FROM Employees E
WHERE Salary > (
    SELECT AVG(Salary)
    FROM Employees
    WHERE DeptID = E.DeptID
);

-- TASK 18: FIND HIGHEST SALARY IN EACH DEPARTMENT

SELECT
    DeptID,
    MAX(Salary) AS HighestSalary
FROM Employees
GROUP BY DeptID;

-- TASK 19: CTE - HIGH SALARY EMPLOYEES

WITH HighSalary AS (
    SELECT *
    FROM Employees
    WHERE Salary > 60000
)
SELECT *
FROM HighSalary;

-- TASK 20: FIND DEPARTMENTS WITHOUT EMPLOYEES

SELECT *
FROM Departments D
WHERE NOT EXISTS (
    SELECT 1
    FROM Employees E
    WHERE E.DeptID = D.DeptID
);


-- =====================================================
-- WINDOW FUNCTIONS
-- =====================================================

-- TASK 21: ROW_NUMBER

SELECT
    EmpName,
    Salary,
    ROW_NUMBER() OVER (
        ORDER BY Salary DESC
    ) AS RowNum
FROM Employees;

-- TASK 22: RANK

SELECT
    EmpName,
    Salary,
    RANK() OVER (
        ORDER BY Salary DESC
    ) AS SalaryRank
FROM Employees;

-- TASK 23: DENSE_RANK

SELECT
    EmpName,
    Salary,
    DENSE_RANK() OVER (
        ORDER BY Salary DESC
    ) AS DenseRank
FROM Employees;

-- TASK 24: TOP 3 EMPLOYEES IN EACH DEPARTMENT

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
WHERE Rnk <= 3;

-- TASK 25: RUNNING TOTAL

SELECT
    EmpName,
    Salary,
    SUM(Salary) OVER (
        ORDER BY EmpID
        ROWS BETWEEN UNBOUNDED PRECEDING
        AND CURRENT ROW
    ) AS RunningTotal
FROM Employees;

-- TASK 26: LAG AND LEAD

SELECT
    EmpName,
    Salary,
    LAG(Salary) OVER (ORDER BY EmpID) AS PreviousSalary,
    LEAD(Salary) OVER (ORDER BY EmpID) AS NextSalary
FROM Employees;


-- =====================================================
-- ADVANCED BUSINESS QUERIES
-- =====================================================

-- TASK 27: FIND EMPLOYEES EARNING MORE THAN MANAGERS

SELECT
    E.EmpName AS EmployeeName,
    E.Salary AS EmployeeSalary,
    M.EmpName AS ManagerName,
    M.Salary AS ManagerSalary
FROM Employees E
JOIN Employees M
ON E.ManagerID = M.EmpID
WHERE E.Salary > M.Salary;

-- TASK 28: SALARY CATEGORIZATION

SELECT
    EmpName,
    Salary,
    CASE
        WHEN Salary >= 80000 THEN 'High'
        WHEN Salary >= 50000 THEN 'Medium'
        ELSE 'Low'
    END AS SalaryCategory
FROM Employees;

-- TASK 29: FIND EMPLOYEES HIRED AFTER 2022

SELECT *
FROM Employees
WHERE HireDate >= '2023-01-01';

-- TASK 30: FIND THE DEPARTMENT WITH HIGHEST TOTAL SALARY

SELECT
    D.DeptName,
    SUM(E.Salary) AS TotalSalary
FROM Departments D
JOIN Employees E
ON D.DeptID = E.DeptID
GROUP BY D.DeptName
ORDER BY TotalSalary DESC
FETCH FIRST 1 ROW ONLY;


