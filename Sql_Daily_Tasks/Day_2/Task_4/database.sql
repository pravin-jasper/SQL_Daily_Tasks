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
(112, 'Anu', 45000, 2, 105, '2023-08-20', 'Female'),
(113, 'Manoj', 90000, 3, 104, '2018-06-15', 'Male'),
(114, 'Geetha', 50000, 4, 107, '2022-12-10', 'Female'),
(115, 'Suresh', 85000, 5, 106, '2019-11-25', 'Male');


-- =====================================================
-- TASK 1: FIND THE HIGHEST SALARY IN EACH DEPARTMENT
-- =====================================================

SELECT
    DeptID,
    MAX(Salary) AS HighestSalary
FROM Employees
GROUP BY DeptID;


-- TASK 2: FIND THE SECOND-HIGHEST SALARY IN EACH DEPARTMENT

WITH SalaryRank AS (
    SELECT *,
           DENSE_RANK() OVER (
               PARTITION BY DeptID
               ORDER BY Salary DESC
           ) AS Rnk
    FROM Employees
)
SELECT *
FROM SalaryRank
WHERE Rnk = 2;


-- TASK 3: FIND THE THIRD-HIGHEST SALARY

WITH SalaryRank AS (
    SELECT DISTINCT Salary,
           DENSE_RANK() OVER (
               ORDER BY Salary DESC
           ) AS Rnk
    FROM Employees
)
SELECT Salary
FROM SalaryRank
WHERE Rnk = 3;


-- TASK 4: FIND TOP 3 EMPLOYEES IN EACH DEPARTMENT

WITH EmployeeRank AS (
    SELECT *,
           ROW_NUMBER() OVER (
               PARTITION BY DeptID
               ORDER BY Salary DESC
           ) AS Rnk
    FROM Employees
)
SELECT *
FROM EmployeeRank
WHERE Rnk <= 3;


-- TASK 5: FIND EMPLOYEES EARNING MORE THAN COMPANY AVERAGE

SELECT *
FROM Employees
WHERE Salary > (
    SELECT AVG(Salary)
    FROM Employees
);


-- TASK 6: FIND EMPLOYEES EARNING MORE THAN
-- THEIR DEPARTMENT AVERAGE

SELECT *
FROM Employees E
WHERE Salary > (
    SELECT AVG(Salary)
    FROM Employees
    WHERE DeptID = E.DeptID
);


-- TASK 7: FIND DEPARTMENTS HAVING MORE THAN 2 EMPLOYEES

SELECT
    DeptID,
    COUNT(*) AS TotalEmployees
FROM Employees
GROUP BY DeptID
HAVING COUNT(*) > 2;


-- TASK 8: FIND DEPARTMENTS WITHOUT EMPLOYEES

SELECT *
FROM Departments D
WHERE NOT EXISTS (
    SELECT 1
    FROM Employees E
    WHERE E.DeptID = D.DeptID
);


-- TASK 9: FIND EMPLOYEES WITHOUT A MANAGER

SELECT *
FROM Employees
WHERE ManagerID IS NULL;


-- TASK 10: FIND EMPLOYEES AND THEIR MANAGER NAMES

SELECT
    E.EmpName AS EmployeeName,
    M.EmpName AS ManagerName
FROM Employees E
LEFT JOIN Employees M
ON E.ManagerID = M.EmpID;


-- TASK 11: FIND EMPLOYEES WHO EARN MORE THAN THEIR MANAGERS

SELECT
    E.EmpName AS EmployeeName,
    E.Salary AS EmployeeSalary,
    M.EmpName AS ManagerName,
    M.Salary AS ManagerSalary
FROM Employees E
JOIN Employees M
ON E.ManagerID = M.EmpID
WHERE E.Salary > M.Salary;


-- TASK 12: FIND DUPLICATE SALARIES

SELECT
    Salary,
    COUNT(*) AS TotalEmployees
FROM Employees
GROUP BY Salary
HAVING COUNT(*) > 1;


-- TASK 13: FIND THE EMPLOYEE WITH THE HIGHEST SALARY

SELECT *
FROM Employees
WHERE Salary = (
    SELECT MAX(Salary)
    FROM Employees
);


-- TASK 14: FIND THE DEPARTMENT WITH THE HIGHEST
-- TOTAL SALARY

SELECT
    DeptID,
    SUM(Salary) AS TotalSalary
FROM Employees
GROUP BY DeptID
ORDER BY TotalSalary DESC
FETCH FIRST 1 ROW ONLY;


-- TASK 15: FIND DEPARTMENT-WISE AVERAGE SALARY

SELECT
    D.DeptName,
    AVG(E.Salary) AS AverageSalary
FROM Departments D
JOIN Employees E
ON D.DeptID = E.DeptID
GROUP BY D.DeptName;


-- TASK 16: FIND EMPLOYEES HIRED IN 2022

SELECT *
FROM Employees
WHERE HireDate >= '2022-01-01'
AND HireDate < '2023-01-01';


-- TASK 17: DISPLAY EMPLOYEE NAME IN UPPERCASE

SELECT
    UPPER(EmpName) AS EmployeeName
FROM Employees;


-- TASK 18: DISPLAY SALARY RANKING

SELECT
    EmpName,
    Salary,
    ROW_NUMBER() OVER (ORDER BY Salary DESC) AS RowNum,
    RANK() OVER (ORDER BY Salary DESC) AS SalaryRank,
    DENSE_RANK() OVER (ORDER BY Salary DESC) AS DenseRank
FROM Employees;


-- TASK 19: FIND RUNNING TOTAL OF SALARIES

SELECT
    EmpName,
    Salary,
    SUM(Salary) OVER (
        ORDER BY EmpID
        ROWS BETWEEN UNBOUNDED PRECEDING AND CURRENT ROW
    ) AS RunningTotal
FROM Employees;


-- TASK 20: COMPARE CURRENT AND PREVIOUS SALARY

SELECT
    EmpName,
    Salary,
    LAG(Salary) OVER (ORDER BY EmpID) AS PreviousSalary
FROM Employees;


-- TASK 21: DISPLAY NEXT EMPLOYEE SALARY

SELECT
    EmpName,
    Salary,
    LEAD(Salary) OVER (ORDER BY EmpID) AS NextSalary
FROM Employees;


-- TASK 22: FIND EMPLOYEES WITH SALARY
-- BETWEEN 50000 AND 80000

SELECT *
FROM Employees
WHERE Salary BETWEEN 50000 AND 80000;


-- TASK 23: CATEGORIZE SALARY

SELECT
    EmpName,
    Salary,
    CASE
        WHEN Salary >= 80000 THEN 'High'
        WHEN Salary >= 50000 THEN 'Medium'
        ELSE 'Low'
    END AS SalaryCategory
FROM Employees;


-- TASK 24: FIND MALE AND FEMALE EMPLOYEE COUNTS

SELECT
    Gender,
    COUNT(*) AS TotalEmployees
FROM Employees
GROUP BY Gender;


-- TASK 25: FIND TOP 3 SALARY LEVELS
-- WITHOUT DUPLICATE RANK NUMBERS

WITH SalaryRank AS (
    SELECT
        EmpID,
        EmpName,
        Salary,
        DENSE_RANK() OVER (
            ORDER BY Salary DESC
        ) AS Rnk
    FROM Employees
)
SELECT *
FROM SalaryRank
WHERE Rnk <= 3
ORDER BY Salary DESC;


