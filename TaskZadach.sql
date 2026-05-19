CREATE DATABASE TaskBankSystem

USE TaskBankSystem

--1.Customers

CREATE TABLE Customers (
    CustomerID INT IDENTITY(1,1) PRIMARY KEY,
    FullName NVARCHAR(100) NOT NULL,
    DOB DATE NOT NULL,
    Email NVARCHAR(100) NOT NULL UNIQUE,
    PhoneNumber NVARCHAR(20),
    Address NVARCHAR(255),
    NationalID NVARCHAR(50) UNIQUE,
    TaxID NVARCHAR(50),
    EmploymentStatus NVARCHAR(50),
    AnnualIncome DECIMAL(18,2),
    CreatedAt DATETIME DEFAULT GETDATE(),
    UpdatedAt DATETIME DEFAULT GETDATE()
);

select*from customers
--2. Branches
CREATE TABLE Branches (
    BranchID INT IDENTITY(1,1) PRIMARY KEY,
    BranchName NVARCHAR(100) NOT NULL,
    Address NVARCHAR(255),
    City NVARCHAR(50),
    State NVARCHAR(50),
    Country NVARCHAR(50),
    ManagerID INT NULL,
    ContactNumber NVARCHAR(20)
);

--3.Employees

CREATE TABLE Employees (
    EmployeeID INT IDENTITY(1,1) PRIMARY KEY,
    BranchID INT NOT NULL,
    FullName NVARCHAR(100) NOT NULL,
    Position NVARCHAR(50),
    Department NVARCHAR(50),
    Salary DECIMAL(18,2),
    HireDate DATE,
    Status NVARCHAR(20),
    FOREIGN KEY (BranchID) REFERENCES Branches(BranchID)
);

ALTER TABLE Branches
ADD CONSTRAINT FK_Branches_ManagerID FOREIGN KEY (ManagerID) REFERENCES Employees(EmployeeID);


--4.Accounts 
CREATE TABLE Accounts (
    AccountID INT IDENTITY(1,1) PRIMARY KEY,
    CustomerID INT NOT NULL,
    AccountType NVARCHAR(50),
    Balance DECIMAL(18,2),
    Currency NVARCHAR(10),
    Status NVARCHAR(20),
    BranchID INT,
    CreatedDate DATE,
    FOREIGN KEY (CustomerID) REFERENCES Customers(CustomerID),
    FOREIGN KEY (BranchID) REFERENCES Branches(BranchID)
);

select* from accounts
select*from customers
select*from transactions
select* from branches
select* from employees
--5. Transactions 

CREATE TABLE Transactions (
    TransactionID INT IDENTITY(1,1) PRIMARY KEY,
    AccountID INT NOT NULL,
    TransactionType NVARCHAR(50),
    Amount DECIMAL(18,2),
    Currency NVARCHAR(10),
    Date DATETIME,
    Status NVARCHAR(20),
    ReferenceNo NVARCHAR(100),
    FOREIGN KEY (AccountID) REFERENCES Accounts(AccountID)
);


--6 CreditCards

CREATE TABLE CreditCards (
    CardID INT IDENTITY(1,1) PRIMARY KEY,
    CustomerID INT NOT NULL,
    CardNumber NVARCHAR(16) NOT NULL UNIQUE,
    CardType NVARCHAR(50),
    CVV NVARCHAR(4),
    ExpiryDate DATE,
    Limit DECIMAL(18,2),
    Status NVARCHAR(20),
    FOREIGN KEY (CustomerID) REFERENCES Customers(CustomerID)
);

--7. CreditCardTransactions 

CREATE TABLE CreditCardTransactions (
    TransactionID INT IDENTITY(1,1) PRIMARY KEY,
    CardID INT NOT NULL,
    Merchant NVARCHAR(100),
    Amount DECIMAL(18,2),
    Currency NVARCHAR(10),
    Date DATETIME,
    Status NVARCHAR(20),
    FOREIGN KEY (CardID) REFERENCES CreditCards(CardID)
);

--8.OnlineBankingUsers 

CREATE TABLE OnlineBankingUsers (
    UserID INT IDENTITY(1,1) PRIMARY KEY,
    CustomerID INT NOT NULL,
    Username NVARCHAR(50) UNIQUE,
    PasswordHash NVARCHAR(255),
    LastLogin DATETIME,
    FOREIGN KEY (CustomerID) REFERENCES Customers(CustomerID)
);
 
 --9.BillPayments

 CREATE TABLE BillPayments (
    PaymentID INT IDENTITY(1,1) PRIMARY KEY,
    CustomerID INT NOT NULL,
    BillerName NVARCHAR(100),
    Amount DECIMAL(18,2),
    Date DATETIME,
    Status NVARCHAR(20),
    FOREIGN KEY (CustomerID) REFERENCES Customers(CustomerID)
);

--10.  MobileBankingTransactions

CREATE TABLE MobileBankingTransactions (
    TransactionID INT IDENTITY(1,1) PRIMARY KEY,
    CustomerID INT NOT NULL,
    DeviceID NVARCHAR(100),
    AppVersion NVARCHAR(20),
    TransactionType NVARCHAR(50),
    Amount DECIMAL(18,2),
    Date DATETIME,
    FOREIGN KEY (CustomerID) REFERENCES Customers(CustomerID)
);

--11. Loans

CREATE TABLE Loans (
    LoanID INT IDENTITY(1,1) PRIMARY KEY,
    CustomerID INT NOT NULL,
    LoanType NVARCHAR(50),
    Amount DECIMAL(18,2),
    InterestRate DECIMAL(5,2),
    StartDate DATE,
    EndDate DATE,
    Status NVARCHAR(20),
    FOREIGN KEY (CustomerID) REFERENCES Customers(CustomerID)
);

--12 LoanPayments

CREATE TABLE LoanPayments (
    PaymentID INT IDENTITY(1,1) PRIMARY KEY,
    LoanID INT NOT NULL,
    AmountPaid DECIMAL(18,2),
    PaymentDate DATE,
    RemainingBalance DECIMAL(18,2),
    FOREIGN KEY (LoanID) REFERENCES Loans(LoanID)
);

--13 CreditScores

CREATE TABLE CreditScores (
    CustomerID INT PRIMARY KEY,
    CreditScore INT,
    UpdatedAt DATETIME,
    FOREIGN KEY (CustomerID) REFERENCES Customers(CustomerID)
);

--14- DebtCollection 

CREATE TABLE DebtCollection (
    DebtID INT IDENTITY(1,1) PRIMARY KEY,
    CustomerID INT NOT NULL,
    AmountDue DECIMAL(18,2),
    DueDate DATE,
    CollectorAssigned NVARCHAR(100),
    FOREIGN KEY (CustomerID) REFERENCES Customers(CustomerID)
);


--15 KYC

CREATE TABLE KYC (
    KYCID INT IDENTITY(1,1) PRIMARY KEY,
    CustomerID INT NOT NULL,
    DocumentType NVARCHAR(50),
    DocumentNumber NVARCHAR(100),
    VerifiedBy NVARCHAR(100),
    FOREIGN KEY (CustomerID) REFERENCES Customers(CustomerID)
);

--16- FraudDetection

CREATE TABLE FraudDetection (
    FraudID INT IDENTITY(1,1) PRIMARY KEY,
    CustomerID INT NOT NULL,
    TransactionID INT NOT NULL,
    RiskLevel NVARCHAR(50),
    ReportedDate DATETIME,
    FOREIGN KEY (CustomerID) REFERENCES Customers(CustomerID),
    FOREIGN KEY (TransactionID) REFERENCES Transactions(TransactionID)
);


--17. AMLCases

CREATE TABLE AMLCases (
    CaseID INT IDENTITY(1,1) PRIMARY KEY,
    CustomerID INT NOT NULL,
    CaseType NVARCHAR(50),
    Status NVARCHAR(50),
    InvestigatorID INT,
    FOREIGN KEY (CustomerID) REFERENCES Customers(CustomerID)
    -- InvestigatorID references Employees if needed
);


--18-RegulatoryReports 

CREATE TABLE RegulatoryReports (
    ReportID INT IDENTITY(1,1) PRIMARY KEY,
    ReportType NVARCHAR(100),
    SubmissionDate DATE
);

--19  Departments
CREATE TABLE Departments (
    DepartmentID INT IDENTITY(1,1) PRIMARY KEY,
    DepartmentName NVARCHAR(100),
    ManagerID INT,
    FOREIGN KEY (ManagerID) REFERENCES Employees(EmployeeID)
);

--20 Salaries
CREATE TABLE Salaries (
    SalaryID INT IDENTITY(1,1) PRIMARY KEY,
    EmployeeID INT NOT NULL,
    BaseSalary DECIMAL(18,2),
    Bonus DECIMAL(18,2),
    Deductions DECIMAL(18,2),
    PaymentDate DATE,
    FOREIGN KEY (EmployeeID) REFERENCES Employees(EmployeeID)
);

--21 -EmployeeAttendance

CREATE TABLE EmployeeAttendance (
    AttendanceID INT IDENTITY(1,1) PRIMARY KEY,
    EmployeeID INT NOT NULL,
    CheckInTime DATETIME,
    CheckOutTime DATETIME,
    TotalHours DECIMAL(5,2),
    FOREIGN KEY (EmployeeID) REFERENCES Employees(EmployeeID)
);
--22- Investments

CREATE TABLE Investments (
    InvestmentID INT IDENTITY(1,1) PRIMARY KEY,
    CustomerID INT NOT NULL,
    InvestmentType NVARCHAR(50),
    Amount DECIMAL(18,2),
    ROI DECIMAL(5,2),
    MaturityDate DATE,
    FOREIGN KEY (CustomerID) REFERENCES Customers(CustomerID)
);

--23 StockTradingAccounts

CREATE TABLE StockTradingAccounts (
    AccountID INT PRIMARY KEY,
    CustomerID INT NOT NULL,
    BrokerageFirm NVARCHAR(100),
    TotalInvested DECIMAL(18,2),
    CurrentValue DECIMAL(18,2),
    FOREIGN KEY (AccountID) REFERENCES Accounts(AccountID),
    FOREIGN KEY (CustomerID) REFERENCES Customers(CustomerID)
);

--24 ForeignExchange

CREATE TABLE ForeignExchange (
    FXID INT IDENTITY(1,1) PRIMARY KEY,
    CustomerID INT NOT NULL,
    CurrencyPair NVARCHAR(20),
    ExchangeRate DECIMAL(18,6),
    AmountExchanged DECIMAL(18,2),
    FOREIGN KEY (CustomerID) REFERENCES Customers(CustomerID)
);


--25- InsurancePolicies

CREATE TABLE InsurancePolicies (
    PolicyID INT IDENTITY(1,1) PRIMARY KEY,
    CustomerID INT NOT NULL,
    InsuranceType NVARCHAR(50),
    PremiumAmount DECIMAL(18,2),
    CoverageAmount DECIMAL(18,2),
    FOREIGN KEY (CustomerID) REFERENCES Customers(CustomerID)
);


--26-  Claims

CREATE TABLE Claims (
    ClaimID INT IDENTITY(1,1) PRIMARY KEY,
    PolicyID INT NOT NULL,
    ClaimAmount DECIMAL(18,2),
    Status NVARCHAR(50),
    FiledDate DATE,
    FOREIGN KEY (PolicyID) REFERENCES InsurancePolicies(PolicyID)
);

--27  UserAccessLogs
CREATE TABLE UserAccessLogs (
    LogID INT IDENTITY(1,1) PRIMARY KEY,
    UserID INT NOT NULL,
    ActionType NVARCHAR(100),
    Timestamp DATETIME
    -- UserID can reference OnlineBankingUsers or Employees depending on design
);

--28 CyberSecurityIncidents

CREATE TABLE CyberSecurityIncidents (
    IncidentID INT IDENTITY(1,1) PRIMARY KEY,
    AffectedSystem NVARCHAR(100),
    ReportedDate DATE,
    ResolutionStatus NVARCHAR(50)
);

--29 - Merchants

CREATE TABLE Merchants (
    MerchantID INT IDENTITY(1,1) PRIMARY KEY,
    MerchantName NVARCHAR(100),
    Industry NVARCHAR(50),
    Location NVARCHAR(255),
    CustomerID INT,
    FOREIGN KEY (CustomerID) REFERENCES Customers(CustomerID)
	);

--30 -- MerchantTransactions 
CREATE TABLE MerchantTransactions(
	TransactionID INT IDENTITY(1,1) PRIMARY KEY, 
	MerchantID INT NOT NULL,
	Amount DECIMAL(15,2) NOT NULL, 
	PaymentMethod NVARCHAR(50), 
	Date DATETIME DEFAULT GETDATE(),

	FOREIGN KEY (MerchantID) REFERENCES Merchants(MerchantID)
	);


DECLARE @i INT = 1;
WHILE @i <= 10000
BEGIN
    INSERT INTO Customers (FullName, DOB, Email, PhoneNumber, Address, NationalID, TaxID, EmploymentStatus, AnnualIncome)
    VALUES (
        CONCAT('Customer ', @i),
        DATEADD(DAY, -1 * (ABS(CHECKSUM(NEWID())) % 15000), GETDATE()),
        CONCAT('customer', @i, '@bankmail.com'),
        CONCAT('+9989', CAST(ABS(CHECKSUM(NEWID())) % 10000000 AS NVARCHAR(10))),
        CONCAT('Street ', @i, ', Tashkent'),
        CONCAT('NID', @i),
        CONCAT('TAX', @i),
        CASE WHEN @i % 3 = 0 THEN 'Employed' WHEN @i % 3 = 1 THEN 'Self-Employed' ELSE 'Unemployed' END,
        CAST(RAND() * 80000 + 2000 AS DECIMAL(18,2))
    );
    SET @i += 1;
END;


INSERT INTO Branches (BranchName, Address, City, State, Country, ContactNumber)
VALUES
('Tashkent Main', 'Amir Temur 45', 'Tashkent', 'Tashkent', 'Uzbekistan', '+998712001122'),
('Samarkand Branch', 'Registan 10', 'Samarkand', 'Samarkand', 'Uzbekistan', '+998662001133'),
('Bukhara Branch', 'Lyabi Hauz 12', 'Bukhara', 'Bukhara', 'Uzbekistan', '+998652001144'),
('Andijan Branch', 'Navoi 21', 'Andijan', 'Andijan', 'Uzbekistan', '+998742001155');


--Employees
DECLARE @e INT = 1;
WHILE @e <= 200
BEGIN
    INSERT INTO Employees (BranchID, FullName, Position, Department, Salary, HireDate, Status)
    VALUES (
        ((@e % 4) + 1),
        CONCAT('Employee ', @e),
        CASE WHEN @e % 4 = 0 THEN 'Manager' WHEN @e % 4 = 1 THEN 'Teller' WHEN @e % 4 = 2 THEN 'Auditor' ELSE 'Analyst' END,
        CASE WHEN @e % 3 = 0 THEN 'Finance' WHEN @e % 3 = 1 THEN 'Operations' ELSE 'IT' END,
        CAST(RAND() * 2000 + 800 AS DECIMAL(18,2)),
        DATEADD(DAY, -ABS(CHECKSUM(NEWID())) % 2000, GETDATE()),
        'Active'
    );
    SET @e += 1;
END;

--Accounts
INSERT INTO Accounts (CustomerID, AccountType, Balance, Currency, Status, BranchID, CreatedDate)
SELECT TOP 10000 
    CustomerID,
    CASE WHEN CustomerID % 3 = 0 THEN 'Savings'
         WHEN CustomerID % 3 = 1 THEN 'Checking'
         ELSE 'Business' END,
    CAST(RAND(CHECKSUM(NEWID())) * 15000 AS DECIMAL(18,2)),
    'USD',
    'Active',
    (ABS(CHECKSUM(NEWID())) % 4) + 1,
    DATEADD(DAY, -ABS(CHECKSUM(NEWID())) % 1000, GETDATE())
FROM Customers;

--Transactions
INSERT INTO Transactions (AccountID, TransactionType, Amount, Currency, Date, Status, ReferenceNo)
SELECT TOP 20000
    AccountID,
    CASE (ABS(CHECKSUM(NEWID())) % 4)
        WHEN 0 THEN 'Deposit'
        WHEN 1 THEN 'Withdrawal'
        WHEN 2 THEN 'Transfer'
        ELSE 'Payment' END,
    CAST(RAND(CHECKSUM(NEWID())) * 3000 AS DECIMAL(18,2)),
    'USD',
    DATEADD(DAY, -ABS(CHECKSUM(NEWID())) % 365, GETDATE()),
    'Completed',
    LEFT(CONVERT(VARCHAR(36), NEWID()), 10)
FROM Accounts;

--CreditCards

INSERT INTO CreditCards (CustomerID, CardNumber, CardType, CVV, ExpiryDate, Limit, Status)
SELECT TOP 5000
    CustomerID,
    RIGHT(CONVERT(VARCHAR(36), NEWID()), 16),
    CASE WHEN CustomerID % 2 = 0 THEN 'Visa' ELSE 'MasterCard' END,
    RIGHT(ABS(CHECKSUM(NEWID())), 3),
    DATEADD(YEAR, 3, GETDATE()),
    CAST(RAND(CHECKSUM(NEWID())) * 7000 + 1000 AS DECIMAL(18,2)),
    'Active'
FROM Customers;


--CrerditCardTransactions

INSERT INTO CreditCardTransactions (CardID, Merchant, Amount, Currency, Date, Status)
SELECT TOP 10000
    CardID,
    CONCAT('Merchant ', ABS(CHECKSUM(NEWID())) % 500),
    CAST(RAND(CHECKSUM(NEWID())) * 800 + 10 AS DECIMAL(18,2)),
    'USD',
    DATEADD(DAY, -ABS(CHECKSUM(NEWID())) % 400, GETDATE()),
    'Approved'
FROM CreditCards;


-- OnlineBankingUsers
INSERT INTO OnlineBankingUsers (CustomerID, Username, PasswordHash, LastLogin)
SELECT TOP 5000
    CustomerID,
    CONCAT('user', CustomerID),
    CONVERT(NVARCHAR(255), NEWID()),
    DATEADD(DAY, -ABS(CHECKSUM(NEWID())) % 20, GETDATE())
FROM Customers;

--BillPayments
INSERT INTO BillPayments (CustomerID, BillerName, Amount, Date, Status)
SELECT TOP 7000
    CustomerID,
    CASE WHEN CustomerID % 2 = 0 THEN 'Electricity' ELSE 'Internet' END,
    CAST(RAND(CHECKSUM(NEWID())) * 200 + 20 AS DECIMAL(18,2)),
    DATEADD(DAY, -ABS(CHECKSUM(NEWID())) % 180, GETDATE()),
    'Paid'
FROM Customers;


--MobileBankingTransactions
INSERT INTO MobileBankingTransactions (CustomerID, DeviceID, AppVersion, TransactionType, Amount, Date)
SELECT TOP 8000
    CustomerID,
    CONCAT('Device', ABS(CHECKSUM(NEWID())) % 1000),
    CONCAT('v', CAST(ABS(CHECKSUM(NEWID())) % 10 AS NVARCHAR(10)), '.0'),
    CASE WHEN CustomerID % 2 = 0 THEN 'Transfer' ELSE 'Payment' END,
    CAST(RAND(CHECKSUM(NEWID())) * 1500 AS DECIMAL(18,2)),
    DATEADD(DAY, -ABS(CHECKSUM(NEWID())) % 200, GETDATE())
FROM Customers;

--Loans
INSERT INTO Loans (CustomerID, LoanType, Amount, InterestRate, StartDate, EndDate, Status)
SELECT TOP 3000
    CustomerID,
    CASE WHEN CustomerID % 2 = 0 THEN 'Personal' ELSE 'Auto' END,
    CAST(RAND(CHECKSUM(NEWID())) * 50000 + 1000 AS DECIMAL(18,2)),
    CAST(RAND() * 10 + 5 AS DECIMAL(5,2)),
    DATEADD(DAY, -ABS(CHECKSUM(NEWID())) % 1500, GETDATE()),
    DATEADD(YEAR, 5, GETDATE()),
    'Active'
FROM Customers;

--LoanPayments

INSERT INTO LoanPayments (LoanID, AmountPaid, PaymentDate, RemainingBalance)
SELECT TOP 6000
    LoanID,
    CAST(RAND(CHECKSUM(NEWID())) * 2000 AS DECIMAL(18,2)),
    DATEADD(DAY, -ABS(CHECKSUM(NEWID())) % 300, GETDATE()),
    CAST(RAND(CHECKSUM(NEWID())) * 10000 AS DECIMAL(18,2))
FROM Loans;


--CreditScores
INSERT INTO CreditScores (CustomerID, CreditScore, UpdatedAt)
SELECT TOP 10000
    CustomerID,
    (ABS(CHECKSUM(NEWID())) % 400) + 400,
    DATEADD(DAY, -ABS(CHECKSUM(NEWID())) % 30, GETDATE())
FROM Customers;

--DebtCollection
INSERT INTO DebtCollection (CustomerID, AmountDue, DueDate, CollectorAssigned)
SELECT TOP 500
    CustomerID,
    CAST(RAND(CHECKSUM(NEWID())) * 5000 AS DECIMAL(18,2)),
    DATEADD(DAY, -ABS(CHECKSUM(NEWID())) % 60, GETDATE()),
    CONCAT('Collector ', ABS(CHECKSUM(NEWID())) % 50)
FROM Customers;


--KYC
INSERT INTO KYC (CustomerID, DocumentType, DocumentNumber, VerifiedBy)
SELECT TOP 10000
    CustomerID,
    'Passport',
    CONCAT('DOC', ABS(CHECKSUM(NEWID())) % 999999),
    CONCAT('Verifier ', ABS(CHECKSUM(NEWID())) % 100)
FROM Customers;

--FraudDetection
INSERT INTO FraudDetection (CustomerID, TransactionID, RiskLevel, ReportedDate)
SELECT TOP 300
    A.CustomerID,
    T.TransactionID,
    CASE WHEN ABS(CHECKSUM(NEWID())) % 3 = 0 THEN 'High'
         WHEN ABS(CHECKSUM(NEWID())) % 3 = 1 THEN 'Medium'
         ELSE 'Low' END,
    DATEADD(DAY, -ABS(CHECKSUM(NEWID())) % 30, GETDATE())
FROM Transactions T
JOIN Accounts A ON T.AccountID = A.AccountID;

--AMLCases
INSERT INTO AMLCases (CustomerID, CaseType, Status, InvestigatorID)
SELECT TOP 300
    CustomerID,
    CASE WHEN CustomerID % 2 = 0 THEN 'Suspicious Transfer' ELSE 'Unusual Deposit' END,
    'Open',
    (ABS(CHECKSUM(NEWID())) % 200) + 1
FROM Customers;


--RegulatoryReports
INSERT INTO RegulatoryReports (ReportType, SubmissionDate)
SELECT TOP 200
    CASE WHEN ABS(CHECKSUM(NEWID())) % 2 = 0 THEN 'Monthly Report' ELSE 'AML Report' END,
    DATEADD(DAY, -ABS(CHECKSUM(NEWID())) % 120, GETDATE())
FROM sys.objects;

-- Departments
INSERT INTO Departments (DepartmentName, ManagerID)
VALUES
('Finance', 1),
('Operations', 2),
('IT', 3),
('Customer Service', 4),
('Risk & Compliance', 5);


--Salaries
INSERT INTO Salaries (EmployeeID, BaseSalary, Bonus, Deductions, PaymentDate)
SELECT TOP 500
    EmployeeID,
    CAST(RAND(CHECKSUM(NEWID())) * 1500 + 800 AS DECIMAL(18,2)),
    CAST(RAND(CHECKSUM(NEWID())) * 300 AS DECIMAL(18,2)),
    CAST(RAND(CHECKSUM(NEWID())) * 100 AS DECIMAL(18,2)),
    DATEADD(DAY, -ABS(CHECKSUM(NEWID())) % 90, GETDATE())
FROM Employees;


--EmployeeAttendance
INSERT INTO EmployeeAttendance (EmployeeID, CheckInTime, CheckOutTime, TotalHours)
SELECT TOP 1000
    EmployeeID,
    DATEADD(HOUR, 9, DATEADD(DAY, -ABS(CHECKSUM(NEWID())) % 30, GETDATE())),
    DATEADD(HOUR, 17, DATEADD(DAY, -ABS(CHECKSUM(NEWID())) % 30, GETDATE())),
    8.0
FROM Employees;

--Investments
INSERT INTO Investments (CustomerID, InvestmentType, Amount, ROI, MaturityDate)
SELECT TOP 2000
    CustomerID,
    CASE WHEN CustomerID % 3 = 0 THEN 'Bond'
         WHEN CustomerID % 3 = 1 THEN 'Stock'
         ELSE 'Mutual Fund' END,
    CAST(RAND(CHECKSUM(NEWID())) * 20000 + 1000 AS DECIMAL(18,2)),
    CAST(RAND() * 12 + 2 AS DECIMAL(5,2)),
    DATEADD(YEAR, (ABS(CHECKSUM(NEWID())) % 5) + 1, GETDATE())
FROM Customers;

--StockTradingAccounts
INSERT INTO StockTradingAccounts (AccountID, CustomerID, BrokerageFirm, TotalInvested, CurrentValue)
SELECT TOP 1500
    A.AccountID,
    A.CustomerID,
    CASE WHEN A.CustomerID % 2 = 0 THEN 'Freedom Finance' ELSE 'TBC Broker' END,
    CAST(RAND(CHECKSUM(NEWID())) * 15000 AS DECIMAL(18,2)),
    CAST(RAND(CHECKSUM(NEWID())) * 15000 AS DECIMAL(18,2))
FROM Accounts A;


--ForeignExchange
INSERT INTO ForeignExchange (CustomerID, CurrencyPair, ExchangeRate, AmountExchanged)
SELECT TOP 5000
    CustomerID,
    CASE WHEN ABS(CHECKSUM(NEWID())) % 2 = 0 THEN 'USD/UZS' ELSE 'EUR/UZS' END,
    CAST(RAND(CHECKSUM(NEWID())) * 11500 + 10000 AS DECIMAL(18,6)),
    CAST(RAND(CHECKSUM(NEWID())) * 5000 + 100 AS DECIMAL(18,2))
FROM Customers;


--InsurancePolicies
INSERT INTO InsurancePolicies (CustomerID, InsuranceType, PremiumAmount, CoverageAmount)
SELECT TOP 4000
    CustomerID,
    CASE WHEN ABS(CHECKSUM(NEWID())) % 2 = 0 THEN 'Health' ELSE 'Auto' END,
    CAST(RAND(CHECKSUM(NEWID())) * 200 + 50 AS DECIMAL(18,2)),
    CAST(RAND(CHECKSUM(NEWID())) * 20000 + 5000 AS DECIMAL(18,2))
FROM Customers;

--Claims
INSERT INTO Claims (PolicyID, ClaimAmount, Status, FiledDate)
SELECT TOP 1500
    PolicyID,
    CAST(RAND(CHECKSUM(NEWID())) * 5000 AS DECIMAL(18,2)),
    CASE WHEN ABS(CHECKSUM(NEWID())) % 2 = 0 THEN 'Approved' ELSE 'Pending' END,
    DATEADD(DAY, -ABS(CHECKSUM(NEWID())) % 120, GETDATE())
FROM InsurancePolicies;


--UserAccessLogs
INSERT INTO UserAccessLogs (UserID, ActionType, Timestamp)
SELECT TOP 8000
    U.UserID,
    CASE WHEN ABS(CHECKSUM(NEWID())) % 2 = 0 THEN 'Login' ELSE 'Transaction' END,
    DATEADD(MINUTE, -ABS(CHECKSUM(NEWID())) % 10000, GETDATE())
FROM OnlineBankingUsers U;

--CyberSecurityIncidents
INSERT INTO CyberSecurityIncidents (AffectedSystem, ReportedDate, ResolutionStatus)
SELECT TOP 50
    CASE WHEN ABS(CHECKSUM(NEWID())) % 2 = 0 THEN 'CoreBanking' ELSE 'OnlineBanking' END,
    DATEADD(DAY, -ABS(CHECKSUM(NEWID())) % 200, GETDATE()),
    CASE WHEN ABS(CHECKSUM(NEWID())) % 2 = 0 THEN 'Resolved' ELSE 'Open' END
FROM sys.objects;

--Merchants
INSERT INTO Merchants (MerchantName, Industry, Location, CustomerID)
SELECT TOP 1000
    CONCAT('Merchant ', ABS(CHECKSUM(NEWID())) % 5000),
    CASE WHEN ABS(CHECKSUM(NEWID())) % 2 = 0 THEN 'Retail' ELSE 'Services' END,
    CONCAT('Location ', ABS(CHECKSUM(NEWID())) % 200),
    CustomerID
FROM Customers;

--MerchantTransactions
INSERT INTO MerchantTransactions (MerchantID, Amount, PaymentMethod, Date)
SELECT TOP 5000
    M.MerchantID,
    CAST(RAND(CHECKSUM(NEWID())) * 1000 + 20 AS DECIMAL(18,2)),
    CASE WHEN ABS(CHECKSUM(NEWID())) % 2 = 0 THEN 'Card' ELSE 'Transfer' END,
    DATEADD(DAY, -ABS(CHECKSUM(NEWID())) % 90, GETDATE())
FROM Merchants M;

--eng yuqori umumiy balansga ega bo'lgan 3 ta mijoz
SELECT top 3
    c.CustomerID,           -- Mijoz ID
    c.FullName,             -- Mijoz ismi
    SUM(a.Balance) AS TotalBalance  -- Barcha hisoblar bo‘yicha umumiy balans
FROM 
    Customers c
JOIN 
    Accounts a ON c.CustomerID = a.CustomerID
WHERE
    a.Status = 'Active'     -- Faol hisoblar
GROUP BY 
    c.CustomerID, c.FullName
ORDER BY 
    TotalBalance DESC                   -- Eng yuqori 3 ta mijoz


--bir nechta faol qarzga ega mijozlar
SELECT 
    c.CustomerID, 
    c.FullName, 
    COUNT(l.LoanID) AS ActiveLoans  -- Faol qarzlar soni
FROM 
    Customers c
JOIN 
    Loans l ON c.CustomerID = l.CustomerID
WHERE 
    l.Status = 'Active'    -- Faol qarzlar
GROUP BY 
    c.CustomerID, c.FullName
HAVING 
    COUNT(l.LoanID) > 1;   -- 1 dan ortiq faol qarz

--Firibgarlik sifatida belgilangan tranzaksiyalar
	SELECT 
    t.TransactionID, 
    t.AccountID, 
    t.Amount, 
    t.Currency, 
    t.Date, 
    f.RiskLevel, 
    f.ReportedDate
FROM 
    Transactions t
JOIN 
    FraudDetection f ON t.TransactionID = f.TransactionID
WHERE 
    f.RiskLevel = 'High';  -- Yuqori xavf darajasi

--Har bir filial buyicha berilgan qarzlarning umumiy miqdori
	SELECT 
    b.BranchID, 
    b.BranchName, 
    SUM(l.Amount) AS TotalLoanAmount  -- Umumiy qarz summasi
FROM 
    Branches b
JOIN 
    Accounts a ON b.BranchID = a.BranchID
JOIN 
    Loans l ON a.CustomerID = l.CustomerID
WHERE 
    l.Status = 'Active'
GROUP BY 
    b.BranchID, b.BranchName
ORDER BY 
    TotalLoanAmount DESC;

--Bir soat ichida 10000$ dan ortiq tranzaksiyalar qilgan mijozlar

SELECT 
    a.CustomerID,
    t1.TransactionID AS FirstTransaction,
    t2.TransactionID AS SecondTransaction,
    t1.Amount AS FirstAmount,
    t2.Amount AS SecondAmount,
    t1.Date AS FirstDate,
    t2.Date AS SecondDate
FROM 
    Transactions t1
JOIN Transactions t2 
    ON t1.AccountID = t2.AccountID   -- bir xil hisob raqami bo‘yicha
JOIN Accounts a 
    ON t1.AccountID = a.AccountID    -- tranzaksiya kimga tegishli
WHERE 
    t1.TransactionID < t2.TransactionID      -- birinchi tranzaksiya oldinroq
    AND t1.Amount > 10000                    -- 10 ming dollardan ortiq
    AND t2.Amount > 10000
    AND DATEDIFF(HOUR, t1.Date, t2.Date) < 1;  -- 1 soat ichida

-- 10 daqiqa ichida turli mamlakatlardan tranzaksiyalar qilgan mijozlar

SELECT 
    a1.CustomerID,
    t1.TransactionID AS FirstTransaction,
    t2.TransactionID AS SecondTransaction,
    b1.Country AS FirstCountry,
    b2.Country AS SecondCountry,
    t1.Date AS FirstDate,
    t2.Date AS SecondDate
FROM 
    Transactions t1
JOIN Transactions t2 
    ON t1.TransactionID < t2.TransactionID
JOIN Accounts a1 
    ON t1.AccountID = a1.AccountID
JOIN Accounts a2 
    ON t2.AccountID = a2.AccountID
JOIN Branches b1 
    ON a1.BranchID = b1.BranchID
JOIN Branches b2 
    ON a2.BranchID = b2.BranchID
WHERE 
    a1.CustomerID = a2.CustomerID
    AND b1.Country <> b2.Country      -- Mamlakatlar farqli
    AND DATEDIFF(MINUTE, t1.Date, t2.Date) <= 10;  -- 10 daqiqa ichida

select * from Customers
