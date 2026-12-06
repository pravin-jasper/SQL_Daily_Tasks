-- DAY 9: BANKING DATABASE SQL PRACTICE

-- 1. CREATE TABLES

DROP TABLE IF EXISTS Transactions;
DROP TABLE IF EXISTS Loans;
DROP TABLE IF EXISTS Accounts;
DROP TABLE IF EXISTS Customers;
DROP TABLE IF EXISTS Branches;

CREATE TABLE Branches (
    BranchID INT PRIMARY KEY,
    BranchName VARCHAR(50),
    City VARCHAR(50)
);

CREATE TABLE Customers (
    CustomerID INT PRIMARY KEY,
    CustomerName VARCHAR(50),
    City VARCHAR(50),
    Age INT,
    RegistrationDate DATE
);

CREATE TABLE Accounts (
    AccountID INT PRIMARY KEY,
    CustomerID INT,
    BranchID INT,
    AccountType VARCHAR(30),
    Balance DECIMAL(12,2),
    OpenDate DATE,
    FOREIGN KEY (CustomerID) REFERENCES Customers(CustomerID),
    FOREIGN KEY (BranchID) REFERENCES Branches(BranchID)
);

CREATE TABLE Loans (
    LoanID INT PRIMARY KEY,
    CustomerID INT,
    LoanType VARCHAR(30),
    LoanAmount DECIMAL(12,2),
    InterestRate DECIMAL(5,2),
    LoanStatus VARCHAR(30),
    FOREIGN KEY (CustomerID) REFERENCES Customers(CustomerID)
);

CREATE TABLE Transactions (
    TransactionID INT PRIMARY KEY,
    AccountID INT,
    TransactionType VARCHAR(20),
    Amount DECIMAL(12,2),
    TransactionDate DATE,
    Status VARCHAR(20),
    FOREIGN KEY (AccountID) REFERENCES Accounts(AccountID)
);

-- 2. INSERT BRANCHES

INSERT INTO Branches VALUES
(1, 'Anna Nagar Branch', 'Chennai'),
(2, 'MG Road Branch', 'Bangalore'),
(3, 'Banjara Hills Branch', 'Hyderabad'),
(4, 'Andheri Branch', 'Mumbai'),
(5, 'Connaught Place Branch', 'Delhi');

-- 3. INSERT CUSTOMERS

INSERT INTO Customers VALUES
(101, 'Arun', 'Chennai', 28, '2022-01-10'),
(102, 'Bala', 'Bangalore', 35, '2021-03-15'),
(103, 'Charan', 'Hyderabad', 42, '2020-05-20'),
(104, 'Deepa', 'Chennai', 31, '2023-02-11'),
(105, 'Ezhil', 'Mumbai', 45, '2019-08-17'),
(106, 'Farhan', 'Delhi', 29, '2022-11-25'),
(107, 'Gokul', 'Chennai', 38, '2021-07-19'),
(108, 'Hari', 'Bangalore', 50, '2018-09-12'),
(109, 'Indhu', 'Hyderabad', 26, '2024-01-05'),
(110, 'Jagan', 'Coimbatore', 33, '2023-06-21'),
(111, 'Kavya', 'Mumbai', 40, '2020-12-01'),
(112, 'Lokesh', 'Chennai', 55, '2017-04-14');

-- 4. INSERT ACCOUNTS

INSERT INTO Accounts VALUES
(1001, 101, 1, 'Savings', 75000, '2022-01-15'),
(1002, 102, 2, 'Current', 125000, '2021-03-20'),
(1003, 103, 3, 'Savings', 95000, '2020-05-25'),
(1004, 104, 1, 'Salary', 45000, '2023-02-15'),
(1005, 105, 4, 'Savings', 250000, '2019-08-20'),
(1006, 106, 5, 'Current', 180000, '2022-12-01'),
(1007, 107, 1, 'Savings', 65000, '2021-07-25'),
(1008, 108, 2, 'Salary', 300000, '2018-09-15'),
(1009, 109, 3, 'Savings', 35000, '2024-01-10'),
(1010, 110, 1, 'Current', 85000, '2023-06-25'),
(1011, 111, 4, 'Savings', 210000, '2021-01-05'),
(1012, 112, 1, 'Salary', 150000, '2017-04-20');

-- 5. INSERT LOANS

INSERT INTO Loans VALUES
(501, 101, 'Personal', 200000, 10.5, 'Active'),
(502, 102, 'Home', 2500000, 8.5, 'Active'),
(503, 103, 'Car', 800000, 9.0, 'Closed'),
(504, 104, 'Personal', 150000, 11.0, 'Active'),
(505, 105, 'Home', 3500000, 8.0, 'Active'),
(506, 106, 'Education', 500000, 7.5, 'Active'),
(507, 108, 'Car', 600000, 9.5, 'Closed'),
(508, 109, 'Personal', 100000, 12.0, 'Active'),
(509, 111, 'Home', 1800000, 8.25, 'Active');

-- 6. INSERT TRANSACTIONS

INSERT INTO Transactions VALUES
(1, 1001, 'Deposit', 20000, '2025-01-05', 'Success'),
(2, 1001, 'Withdrawal', 5000, '2025-01-10', 'Success'),
(3, 1002, 'Deposit', 50000, '2025-01-12', 'Success'),
(4, 1002, 'Withdrawal', 10000, '2025-01-15', 'Success'),
(5, 1003, 'Deposit', 15000, '2025-01-20', 'Success'),
(6, 1004, 'Withdrawal', 3000, '2025-02-01', 'Failed'),
(7, 1005, 'Deposit', 100000, '2025-02-05', 'Success'),
(8, 1005, 'Withdrawal', 25000, '2025-02-10', 'Success'),
(9, 1006, 'Deposit', 40000, '2025-02-15', 'Success'),
(10, 1007, 'Withdrawal', 10000, '2025-02-20', 'Success'),
(11, 1008, 'Deposit', 75000, '2025-03-01', 'Success'),
(12, 1008, 'Withdrawal', 20000, '2025-03-05', 'Success'),
(13, 1009, 'Deposit', 8000, '2025-03-10', 'Failed'),
(14, 1010, 'Deposit', 30000, '2025-03-15', 'Success'),
(15, 1011, 'Withdrawal', 15000, '2025-03-20', 'Success'),
(16, 1012, 'Deposit', 50000, '2025-04-01', 'Success'),
(17, 1012, 'Withdrawal', 10000, '2025-04-05', 'Success'),
(18, 1003, 'Withdrawal', 7000, '2025-04-10', 'Success'),
(19, 1004, 'Deposit', 12000, '2025-04-15', 'Success'),
(20, 1006, 'Withdrawal', 5000, '2025-04-20', 'Failed'),
(21, 1001, 'Deposit', 25000, '2025-05-01', 'Success'),
(22, 1002, 'Withdrawal', 15000, '2025-05-05', 'Success'),
(23, 1005, 'Deposit', 30000, '2025-05-10', 'Success'),
(24, 1008, 'Deposit', 40000, '2025-05-15', 'Success');

-- =====================================================
-- DAY 9: 35 SQL PRACTICE TASKS
-- =====================================================

-- BASIC QUERIES

-- 1. Display all customers.
SELECT *
FROM Customers;

-- 2. Find customers older than 35 years.
SELECT *
FROM Customers
WHERE Age > 35;

-- 3. Find savings accounts.
SELECT *
FROM Accounts
WHERE AccountType = 'Savings';

-- 4. Find accounts with balance greater than 100000.
SELECT *
FROM Accounts
WHERE Balance > 100000;

-- 5. Find customers registered before 2022.
SELECT *
FROM Customers
WHERE RegistrationDate < '2022-01-01';

-- AGGREGATE FUNCTIONS

-- 6. Find the total balance of all bank accounts.
SELECT SUM(Balance) AS TotalBankBalance
FROM Accounts;

-- 7. Find the average account balance.
SELECT AVG(Balance) AS AverageBalance
FROM Accounts;

-- 8. Count customers city-wise.
SELECT City, COUNT(*) AS CustomerCount
FROM Customers
GROUP BY City;

-- 9. Find total balance by account type.
SELECT
    AccountType,
    SUM(Balance) AS TotalBalance
FROM Accounts
GROUP BY AccountType;

-- 10. Find account types having average balance
-- greater than 100000.
SELECT
    AccountType,
    AVG(Balance) AS AverageBalance
FROM Accounts
GROUP BY AccountType
HAVING AVG(Balance) > 100000;

-- JOINS

-- 11. Display customer names with their account details.
SELECT
    C.CustomerName,
    A.AccountID,
    A.AccountType,
    A.Balance
FROM Customers C
INNER JOIN Accounts A
ON C.CustomerID = A.CustomerID;

-- 12. Display account details with branch names.
SELECT
    A.AccountID,
    A.AccountType,
    A.Balance,
    B.BranchName,
    B.City
FROM Accounts A
INNER JOIN Branches B
ON A.BranchID = B.BranchID;

-- 13. Find customers who do not have any loans.
SELECT C.*
FROM Customers C
LEFT JOIN Loans L
ON C.CustomerID = L.CustomerID
WHERE L.LoanID IS NULL;

-- 14. Find branches having more than two accounts.
SELECT
    B.BranchName,
    COUNT(A.AccountID) AS AccountCount
FROM Branches B
INNER JOIN Accounts A
ON B.BranchID = A.BranchID
GROUP BY B.BranchID, B.BranchName
HAVING COUNT(A.AccountID) > 2;

-- 15. Display customer names with their loan details.
SELECT
    C.CustomerName,
    L.LoanType,
    L.LoanAmount,
    L.LoanStatus
FROM Customers C
INNER JOIN Loans L
ON C.CustomerID = L.CustomerID;

-- TRANSACTION ANALYSIS

-- 16. Find total successful deposits.
SELECT SUM(Amount) AS TotalDeposits
FROM Transactions
WHERE TransactionType = 'Deposit'
  AND Status = 'Success';

-- 17. Find total successful withdrawals.
SELECT SUM(Amount) AS TotalWithdrawals
FROM Transactions
WHERE TransactionType = 'Withdrawal'
  AND Status = 'Success';

-- 18. Find failed transactions.
SELECT *
FROM Transactions
WHERE Status = 'Failed';

-- 19. Count transactions by transaction type.
SELECT
    TransactionType,
    COUNT(*) AS TransactionCount
FROM Transactions
GROUP BY TransactionType;

-- 20. Find accounts having more than two successful transactions.
SELECT
    AccountID,
    COUNT(*) AS TransactionCount
FROM Transactions
WHERE Status = 'Success'
GROUP BY AccountID
HAVING COUNT(*) > 2;

-- SUBQUERIES

-- 21. Find customers whose account balance is above
-- the overall average balance.
SELECT
    C.CustomerName,
    A.Balance
FROM Customers C
INNER JOIN Accounts A
ON C.CustomerID = A.CustomerID
WHERE A.Balance > (
    SELECT AVG(Balance)
    FROM Accounts
);

-- 22. Find the customer with the highest account balance.
SELECT
    C.CustomerName,
    A.Balance
FROM Customers C
INNER JOIN Accounts A
ON C.CustomerID = A.CustomerID
WHERE A.Balance = (
    SELECT MAX(Balance)
    FROM Accounts
);

-- 23. Find the second highest account balance.
SELECT DISTINCT Balance
FROM Accounts
ORDER BY Balance DESC
OFFSET 1 LIMIT 1;

-- 24. Find customers having active loans.
SELECT *
FROM Customers C
WHERE EXISTS (
    SELECT 1
    FROM Loans L
    WHERE L.CustomerID = C.CustomerID
      AND L.LoanStatus = 'Active'
);

-- 25. Find customers whose total active loan amount
-- exceeds 500000.
SELECT
    C.CustomerName,
    SUM(L.LoanAmount) AS TotalActiveLoan
FROM Customers C
INNER JOIN Loans L
ON C.CustomerID = L.CustomerID
WHERE L.LoanStatus = 'Active'
GROUP BY C.CustomerID, C.CustomerName
HAVING SUM(L.LoanAmount) > 500000;

-- CASE STATEMENTS

-- 26. Categorize accounts based on balance.
SELECT
    AccountID,
    Balance,
    CASE
        WHEN Balance >= 200000 THEN 'Premium'
        WHEN Balance >= 100000 THEN 'Standard'
        ELSE 'Basic'
    END AS AccountCategory
FROM Accounts;

-- 27. Categorize customers based on age.
SELECT
    CustomerName,
    Age,
    CASE
        WHEN Age < 30 THEN 'Young'
        WHEN Age <= 45 THEN 'Middle Age'
        ELSE 'Senior'
    END AS AgeCategory
FROM Customers;

-- CTE AND WINDOW FUNCTIONS

-- 28. Find the total successful transaction amount
-- for each account using a CTE.
WITH AccountTransactions AS (
    SELECT
        AccountID,
        SUM(Amount) AS TotalTransactions
    FROM Transactions
    WHERE Status = 'Success'
    GROUP BY AccountID
)
SELECT *
FROM AccountTransactions
ORDER BY TotalTransactions DESC;

-- 29. Rank customers based on account balance.
SELECT
    C.CustomerName,
    A.Balance,
    DENSE_RANK() OVER (
        ORDER BY A.Balance DESC
    ) AS BalanceRank
FROM Customers C
INNER JOIN Accounts A
ON C.CustomerID = A.CustomerID;

-- 30. Find the highest balance account in each branch.
WITH RankedAccounts AS (
    SELECT
        AccountID,
        BranchID,
        Balance,
        ROW_NUMBER() OVER (
            PARTITION BY BranchID
            ORDER BY Balance DESC, AccountID
        ) AS RowNum
    FROM Accounts
)
SELECT *
FROM RankedAccounts
WHERE RowNum = 1;

-- 31. Calculate running total of successful deposits.
SELECT
    TransactionID,
    AccountID,
    TransactionDate,
    Amount,
    SUM(Amount) OVER (
        ORDER BY TransactionDate, TransactionID
    ) AS RunningDepositTotal
FROM Transactions
WHERE TransactionType = 'Deposit'
  AND Status = 'Success';

-- 32. Find previous transaction amount for each account.
SELECT
    AccountID,
    TransactionDate,
    Amount,
    LAG(Amount) OVER (
        PARTITION BY AccountID
        ORDER BY TransactionDate, TransactionID
    ) AS PreviousTransaction
FROM Transactions;

-- ADVANCED INTERVIEW QUESTIONS

-- 33. Find customers who made both deposits and withdrawals.
SELECT
    A.CustomerID,
    C.CustomerName
FROM Accounts A
INNER JOIN Customers C
ON A.CustomerID = C.CustomerID
INNER JOIN Transactions T
ON A.AccountID = T.AccountID
WHERE T.Status = 'Success'
GROUP BY A.CustomerID, C.CustomerName
HAVING COUNT(DISTINCT T.TransactionType) = 2;

-- 34. Find the latest transaction for every account.
WITH LatestTransactions AS (
    SELECT
        TransactionID,
        AccountID,
        TransactionType,
        Amount,
        TransactionDate,
        ROW_NUMBER() OVER (
            PARTITION BY AccountID
            ORDER BY TransactionDate DESC, TransactionID DESC
        ) AS RowNum
    FROM Transactions
)
SELECT
    AccountID,
    TransactionID,
    TransactionType,
    Amount,
    TransactionDate
FROM LatestTransactions
WHERE RowNum = 1;

-- 35. Find customers whose total successful deposits
-- are greater than their total successful withdrawals.
WITH TransactionSummary AS (
    SELECT
        A.CustomerID,
        SUM(
            CASE
                WHEN T.TransactionType = 'Deposit'
                THEN T.Amount
                ELSE 0
            END
        ) AS TotalDeposits,
        SUM(
            CASE
                WHEN T.TransactionType = 'Withdrawal'
                THEN T.Amount
                ELSE 0
            END
        ) AS TotalWithdrawals
    FROM Accounts A
    INNER JOIN Transactions T
    ON A.AccountID = T.AccountID
    WHERE T.Status = 'Success'
    GROUP BY A.CustomerID
)
SELECT
    C.CustomerName,
    TS.TotalDeposits,
    TS.TotalWithdrawals
FROM TransactionSummary TS
INNER JOIN Customers C
ON TS.CustomerID = C.CustomerID
WHERE TS.TotalDeposits > TS.TotalWithdrawals;

