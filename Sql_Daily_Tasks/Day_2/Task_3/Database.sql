-- 1. CREATE DEPARTMENT TABLE

CREATE TABLE Departments (
    DeptID INT PRIMARY KEY,
    DeptName VARCHAR(50),
    Location VARCHAR(50)
);

-- 2. CREATE EMPLOYEE TABLE

CREATE TABLE Employees (
    EmpID INT PRIMARY KEY,
    EmpName VARCHAR(50),
    Salary DECIMAL(10,2),
    DeptID INT,
    ManagerID INT,
    HireDate DATE,
    Gender VARCHAR(10)
);

-- 3. INSERT DEPARTMENT DATA

INSERT INTO Departments VALUES
(1, 'IT', 'Chennai'),
(2, 'HR', 'Bangalore'),
(3, 'Finance', 'Mumbai'),
(4, 'Sales', 'Delhi'),
(5, 'Marketing', 'Hyderabad'),
(6, 'Support', 'Pune');

-- 4. INSERT EMPLOYEE DATA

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
(112, 'Anu', 45000, 2, 105, '2023-08-20', 'Female');

-- =================================================
-- TASK 1: FIND SECOND-HIGHEST SALARY
-- =================================================

SELECT MAX(Salary) AS SecondHighestSalary
FROM Employees
WHERE Salary < (
    SELECT MAX(Salary)
    FROM Employees
);

-- TASK 2: FIND THIRD-HIGHEST SALARY

WITH SalaryRank AS (
    SELECT Salary,
           DENSE_RANK() OVER (ORDER BY Salary DESC) AS Rnk
    FROM Employees
)
SELECT DISTINCT Salary
FROM SalaryRank
WHERE Rnk = 3;

-- TASK 3: FIND HIGHEST SALARY IN EACH DEPARTMENT

SELECT DeptID, MAX(Salary) AS HighestSalary
FROM Employees
GROUP BY DeptID;

-- TASK 4: FIND EMPLOYEES EARNING ABOVE DEPARTMENT AVERAGE

SELECT E.*
FROM Employees E
WHERE Salary > (
    SELECT AVG(Salary)
    FROM Employees
    WHERE DeptID = E.DeptID
);

-- TASK 5: FIND DEPARTMENTS WITHOUT EMPLOYEES

SELECT D.*
FROM Departments D
WHERE NOT EXISTS (
    SELECT 1
    FROM Employees E
    WHERE E.DeptID = D.DeptID
);

-- TASK 6: FIND DUPLICATE SALARIES

SELECT Salary, COUNT(*) AS TotalEmployees
FROM Employees
GROUP BY Salary
HAVING COUNT(*) > 1;

-- TASK 7: FIND EMPLOYEES WITH THE SAME SALARY

SELECT E1.EmpName, E2.EmpName, E1.Salary
FROM Employees E1
JOIN Employees E2
ON E1.Salary = E2.Salary
AND E1.EmpID < E2.EmpID;

-- TASK 8: TOP 2 HIGHEST-PAID EMPLOYEES IN EACH DEPARTMENT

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

-- TASK 9: FIND EMPLOYEES WHO JOINED IN 2022

SELECT *
FROM Employees
WHERE HireDate >= '2022-01-01'
AND HireDate < '2023-01-01';

-- TASK 10: FIND EMPLOYEE AND MANAGER NAMES

SELECT
    E.EmpName AS EmployeeName,
    M.EmpName AS ManagerName
FROM Employees E
LEFT JOIN Employees M
ON E.ManagerID = M.EmpID;

-- TASK 11: DEPARTMENT-WISE TOTAL SALARY

SELECT
    D.DeptName,
    SUM(E.Salary) AS TotalSalary
FROM Departments D
JOIN Employees E
ON D.DeptID = E.DeptID
GROUP BY D.DeptName;

-- TASK 12: FIND DEPARTMENT WITH HIGHEST AVERAGE SALARY

SELECT DeptID, AVG(Salary) AS AverageSalary
FROM Employees
GROUP BY DeptID
ORDER BY AverageSalary DESC
FETCH FIRST 1 ROW ONLY;

-- TASK 13: COUNT MALE AND FEMALE EMPLOYEES

SELECT
    Gender,
    COUNT(*) AS TotalEmployees
FROM Employees
GROUP BY Gender;

-- TASK 14: FIND EMPLOYEES WHOSE NAMES START WITH A

SELECT *
FROM Employees
WHERE EmpName LIKE 'A%';

-- TASK 15: FIND EMPLOYEES WHOSE SALARY IS BETWEEN 40000 AND 70000

SELECT *
FROM Employees
WHERE Salary BETWEEN 40000 AND 70000;

-- TASK 16: FIND THE DEPARTMENT WITH THE MAXIMUM EMPLOYEES

SELECT DeptID, COUNT(*) AS EmployeeCount
FROM Employees
GROUP BY DeptID
ORDER BY EmployeeCount DESC
FETCH FIRST 1 ROW ONLY;

-- TASK 17: FIND EMPLOYEES EARNING MORE THAN THEIR MANAGERS

SELECT
    E.EmpName AS EmployeeName,
    E.Salary AS EmployeeSalary,
    M.EmpName AS ManagerName,
    M.Salary AS ManagerSalary
FROM Employees E
JOIN Employees M
ON E.ManagerID = M.EmpID
WHERE E.Salary > M.Salary;

-- TASK 18: FIND EMPLOYEES WHO EARN THE HIGHEST SALARY

SELECT *
FROM Employees
WHERE Salary = (
    SELECT MAX(Salary)
    FROM Employees
);

-- TASK 19: DISPLAY SALARY RANKING

SELECT
    EmpName,
    Salary,
    ROW_NUMBER() OVER (ORDER BY Salary DESC) AS RowNum,
    RANK() OVER (ORDER BY Salary DESC) AS SalaryRank,
    DENSE_RANK() OVER (ORDER BY Salary DESC) AS DenseRank
FROM Employees;

-- TASK 20: FIND RUNNING TOTAL OF SALARY

SELECT
    EmpName,
    Salary,
    SUM(Salary) OVER (
        ORDER BY EmpID
        ROWS BETWEEN UNBOUNDED PRECEDING AND CURRENT ROW
    ) AS RunningTotal
FROM Employees;

-- TASK 21: FIND PREVIOUS EMPLOYEE SALARY

SELECT
    EmpName,
    Salary,
    LAG(Salary) OVER (ORDER BY EmpID) AS PreviousSalary
FROM Employees;

-- TASK 22: FIND NEXT EMPLOYEE SALARY

SELECT
    EmpName,
    Salary,
    LEAD(Salary) OVER (ORDER BY EmpID) AS NextSalary
FROM Employees;

-- TASK 23: CATEGORIZE EMPLOYEES BASED ON SALARY

SELECT
    EmpName,
    Salary,
    CASE
        WHEN Salary >= 70000 THEN 'High'
        WHEN Salary >= 50000 THEN 'Medium'
        ELSE 'Low'
    END AS SalaryCategory
FROM Employees;

-- TASK 24: FIND EMPLOYEE NAMES IN UPPERCASE

SELECT
    UPPER(EmpName) AS EmployeeName,
    LENGTH(EmpName) AS NameLength
FROM Employees;

-- TASK 25: FIND TOP 3 SALARIES IN THE COMPANY

WITH TopSalaries AS (
    SELECT *,
           DENSE_RANK() OVER (
               ORDER BY Salary DESC
           ) AS Rnk
    FROM Employees
)
SELECT *
FROM TopSalaries
WHERE Rnk <= 3
ORDER BY Salary DESC;

