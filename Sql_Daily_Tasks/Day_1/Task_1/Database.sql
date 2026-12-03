-- 1. EMPLOYEE & DEPARTMENT ANALYSIS   

CREATE TABLE Employees (
    EmpID INT PRIMARY KEY,
    EmpName VARCHAR(50),
    Age INT,
    Salary DECIMAL(10,2),
    Department VARCHAR(50),
    City VARCHAR(50)
);

-- 2. INSERT RECORDS

INSERT INTO Employees VALUES
(1, 'Arun', 25, 30000, 'IT', 'Chennai'),
(2, 'Priya', 28, 45000, 'HR', 'Bangalore'),
(3, 'Rahul', 30, 55000, 'IT', 'Chennai'),
(4, 'Divya', 26, 40000, 'Finance', 'Mumbai'),
(5, 'Kumar', 35, 65000, 'IT', 'Delhi'),
(6, 'Sneha', 29, 50000, 'HR', 'Chennai'),
(7, 'Vijay', 32, 70000, 'Finance', 'Mumbai'),
(8, 'Meena', 24, 25000, 'Sales', 'Delhi'),
(9, 'Ajay', 27, 35000, 'Sales', 'Chennai'),
(10, 'Kavya', 31, 60000, 'IT', 'Bangalore');

-- 3. DISPLAY ALL EMPLOYEES

SELECT * FROM Employees;

-- 4. FIND EMPLOYEES WITH SALARY ABOVE 40000

SELECT *
FROM Employees
WHERE Salary > 40000;

-- 5. FIND EMPLOYEES FROM IT DEPARTMENT

SELECT *
FROM Employees
WHERE Department = 'IT';

-- 6. DISPLAY EMPLOYEES BY HIGHEST SALARY

SELECT *
FROM Employees
ORDER BY Salary DESC;

-- 7. FIND TOTAL EMPLOYEES

SELECT COUNT(*) AS TotalEmployees
FROM Employees;

-- 8. FIND AVERAGE SALARY

SELECT AVG(Salary) AS AverageSalary
FROM Employees;

-- 9. FIND DEPARTMENT-WISE EMPLOYEE COUNT

SELECT Department, COUNT(*) AS TotalEmployees
FROM Employees
GROUP BY Department;

-- 10. FIND DEPARTMENTS WITH MORE THAN 2 EMPLOYEES

SELECT Department, COUNT(*) AS TotalEmployees
FROM Employees
GROUP BY Department
HAVING COUNT(*) > 2;

-- 11. FIND HIGHEST SALARY

SELECT MAX(Salary) AS HighestSalary
FROM Employees;

-- 12. FIND LOWEST SALARY

SELECT MIN(Salary) AS LowestSalary
FROM Employees;

-- 13. FIND EMPLOYEES WHOSE NAME STARTS WITH A

SELECT *
FROM Employees
WHERE EmpName LIKE 'A%';

-- 14. FIND SALARY BETWEEN 30000 AND 60000

SELECT *
FROM Employees
WHERE Salary BETWEEN 30000 AND 60000;

-- 15. FIND SECOND-HIGHEST SALARY

SELECT MAX(Salary) AS SecondHighestSalary
FROM Employees
WHERE Salary < (
    SELECT MAX(Salary)
    FROM Employees
);

-- 16. FIND EMPLOYEES FROM CHENNAI

SELECT *
FROM Employees
WHERE City = 'Chennai';

-- 17. FIND DEPARTMENT-WISE AVERAGE SALARY

SELECT Department, AVG(Salary) AS AverageSalary
FROM Employees
GROUP BY Department;

-- 18. INCREASE SALARY BY 10% FOR IT EMPLOYEES

UPDATE Employees
SET Salary = Salary * 1.10
WHERE Department = 'IT';

-- 19. DELETE EMPLOYEE WITH ID 8

DELETE FROM Employees
WHERE EmpID = 8;

-- 20. DISPLAY FINAL EMPLOYEE RECORDS

SELECT *
FROM Employees
ORDER BY EmpID;
