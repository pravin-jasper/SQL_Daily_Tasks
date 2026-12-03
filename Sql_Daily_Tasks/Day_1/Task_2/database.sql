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
    FOREIGN KEY (DeptID) REFERENCES Departments(DeptID)
);

-- 3. INSERT DEPARTMENT DATA

INSERT INTO Departments VALUES
(1, 'IT', 'Chennai'),
(2, 'HR', 'Bangalore'),
(3, 'Finance', 'Mumbai'),
(4, 'Sales', 'Delhi'),
(5, 'Marketing', 'Hyderabad');

-- 4. INSERT EMPLOYEE DATA

INSERT INTO Employees VALUES
(101, 'Arun', 50000, 1, NULL, '2022-01-10'),
(102, 'Priya', 60000, 1, 101, '2021-05-15'),
(103, 'Rahul', 45000, 2, 101, '2023-03-20'),
(104, 'Divya', 70000, 3, 102, '2020-07-12'),
(105, 'Kumar', 55000, 2, 101, '2022-11-05'),
(106, 'Sneha', 80000, 1, 102, '2019-02-18'),
(107, 'Vijay', 40000, 4, 104, '2024-01-01'),
(108, 'Meena', 65000, 3, 104, '2021-08-25'),
(109, 'Ajay', 35000, 4, 107, '2023-06-10'),
(110, 'Kavya', 75000, 5, 106, '2020-09-30');

-- =========================================
-- TASK 1: INNER JOIN
-- Display employee name and department name

SELECT
    E.EmpName,
    D.DeptName
FROM Employees E
INNER JOIN Departments D
ON E.DeptID = D.DeptID;


-- TASK 2: LEFT JOIN
-- Display all employees and their departments

SELECT
    E.EmpName,
    D.DeptName
FROM Employees E
LEFT JOIN Departments D
ON E.DeptID = D.DeptID;


-- TASK 3: RIGHT JOIN
-- Display all departments and employees

SELECT
    E.EmpName,
    D.DeptName
FROM Employees E
RIGHT JOIN Departments D
ON E.DeptID = D.DeptID;


-- TASK 4: SELF JOIN
-- Display employee and manager names

SELECT
    E.EmpName AS EmployeeName,
    M.EmpName AS ManagerName
FROM Employees E
LEFT JOIN Employees M
ON E.ManagerID = M.EmpID;


-- TASK 5: GROUP BY
-- Find department-wise total salary

SELECT
    DeptID,
    SUM(Salary) AS TotalSalary
FROM Employees
GROUP BY DeptID;


-- TASK 6: HAVING
-- Find departments with average salary above 50000

SELECT
    DeptID,
    AVG(Salary) AS AverageSalary
FROM Employees
GROUP BY DeptID
HAVING AVG(Salary) > 50000;


-- TASK 7: SUBQUERY
-- Find employees earning above average salary

SELECT *
FROM Employees
WHERE Salary > (
    SELECT AVG(Salary)
    FROM Employees
);


-- TASK 8: SECOND-HIGHEST SALARY

SELECT MAX(Salary) AS SecondHighestSalary
FROM Employees
WHERE Salary < (
    SELECT MAX(Salary)
    FROM Employees
);


-- TASK 9: CTE
-- Find employees earning above 50000

WITH HighSalary AS (
    SELECT *
    FROM Employees
    WHERE Salary > 50000
)
SELECT *
FROM HighSalary;


-- TASK 10: ROW_NUMBER
-- Assign row numbers based on salary

SELECT
    EmpName,
    Salary,
    ROW_NUMBER() OVER (
        ORDER BY Salary DESC
    ) AS RowNum
FROM Employees;


-- TASK 11: RANK
-- Rank employees by salary

SELECT
    EmpName,
    Salary,
    RANK() OVER (
        ORDER BY Salary DESC
    ) AS SalaryRank
FROM Employees;


-- TASK 12: DENSE_RANK
-- Rank employees without skipping rank numbers

SELECT
    EmpName,
    Salary,
    DENSE_RANK() OVER (
        ORDER BY Salary DESC
    ) AS DenseRank
FROM Employees;


-- TASK 13: TOP 2 SALARIES IN EACH DEPARTMENT

WITH DepartmentRank AS (
    SELECT
        EmpName,
        Salary,
        DeptID,
        DENSE_RANK() OVER (
            PARTITION BY DeptID
            ORDER BY Salary DESC
        ) AS SalaryRank
    FROM Employees
)
SELECT *
FROM DepartmentRank
WHERE SalaryRank <= 2;


-- TASK 14: CASE
-- Categorize employee salaries

SELECT
    EmpName,
    Salary,
    CASE
        WHEN Salary >= 70000 THEN 'High'
        WHEN Salary >= 50000 THEN 'Medium'
        ELSE 'Low'
    END AS SalaryCategory
FROM Employees;


-- TASK 15: EXISTS
-- Find departments having employees

SELECT *
FROM Departments D
WHERE EXISTS (
    SELECT 1
    FROM Employees E
    WHERE E.DeptID = D.DeptID
);


-- TASK 16: NOT EXISTS
-- Find departments without employees

SELECT *
FROM Departments D
WHERE NOT EXISTS (
    SELECT 1
    FROM Employees E
    WHERE E.DeptID = D.DeptID
);


-- TASK 17: CORRELATED SUBQUERY
-- Find highest-paid employee in each department

SELECT *
FROM Employees E
WHERE Salary = (
    SELECT MAX(Salary)
    FROM Employees
    WHERE DeptID = E.DeptID
);


-- TASK 18: UNION
-- Combine two employee lists

SELECT EmpName
FROM Employees
WHERE Salary > 60000

UNION

SELECT EmpName
FROM Employees
WHERE DeptID = 1;


-- TASK 19: LAG
-- Compare current salary with previous salary

SELECT
    EmpName,
    Salary,
    LAG(Salary) OVER (
        ORDER BY EmpID
    ) AS PreviousSalary
FROM Employees;


-- TASK 20: LEAD
-- Display next employee salary

SELECT
    EmpName,
    Salary,
    LEAD(Salary) OVER (
        ORDER BY EmpID
    ) AS NextSalary
FROM Employees;


