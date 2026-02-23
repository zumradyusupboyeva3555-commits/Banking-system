create database Banking_System
use Banking_System

---Tables
--1
select * from Customers

Create table Customers(
CustomerID INT PRIMARY KEY,
Fullname VARCHAR (50),
DOB DATE,
Email VARCHAR (50),
Phonenumber VARCHAR (50),
Address VARCHAR (50),
NationalID VARCHAR (50),
TaxID VARCHAR (50),
EmployementStatus VARCHAR(50),
AnnualIncome DECIMAL(10,2),
CreatedAt DATE,
UpdatedAt DATE
)
alter table customers
alter AnnualIncome

ALTER TABLE dbo.customers
ALTER COLUMN AnnualIncome float;

----------------------------------------
--2
select * from Accounts
Create table Accounts(
AccountID INT PRIMARY KEY,
CustomerID INT,
AccountType VARCHAR(50),
Balance DECIMAL(10,2),
Currency VARCHAR(50),
Status VARCHAR(50),
BranchID INT,
CreatedDate DATE,
FOREIGN KEY (CustomerID) REFERENCES Customers (CustomerID),
FOREIGN KEY (BranchID) REFERENCES Branches (BranchID)
)

------------------------------------------------
--3
select * from Transactions

Create table Transactions (
TransactionID INT PRIMARY KEY,
AccountID INT,
TransactionType VARCHAR(50),
Amount DECIMAL(10,2),
Currency VARCHAR(50),
Date DATE,
Status VARCHAR(50),
ReferenceNumber VARCHAR(50),
FOREIGN KEY (AccountID) REFERENCES Accounts (AccountID)
)

select * from Transactions
-----------------------------------------------------
--4
select * from Branches

Create table Branches (
BranchID INT PRIMARY KEY,
BranchName VARCHAR(50),
Address VARCHAR(50),
City VARCHAR(50),
State VARCHAR(50),
Country VARCHAR(50),
ManagerID INT,
ContactNumber VARCHAR(50),
FOREIGN KEY (ManagerID) REFERENCES Employees (EmployeeID)
)

---------------------------------------------------------
--5
select * from Employees
Create table Employees (
EmployeeID INT PRIMARY KEY,
BranchID INT,
FullName VARCHAR(50),
Position VARCHAR(50),
Department VARCHAR(50),
Salary DECIMAL(10,2),
HireDate DATE,
Status VARCHAR(50));

IF EXISTS (SELECT 1 FROM sys.foreign_keys WHERE name = 'FK_Employees_Branches')
  ALTER TABLE dbo.Employees DROP CONSTRAINT FK_Employees_Branches;

ALTER TABLE dbo.Employees ALTER COLUMN BranchID INT NULL;

alter table Employees
add constraint FK_Employees_Branches
foreign key (BranchID)
references Branches (BranchID)

select * from Employees
----------------------------------------------------
—-6
select * from CreditCards
Create table CreditCards (
CardID INT PRIMARY KEY,
CustomerID INT,
CardNumber VARCHAR (50),
CardType VARCHAR (50),
CVV INT,
ExpiryDate DATE,
Limit VARCHAR (50),
Status VARCHAR (50),
FOREIGN KEY (CustomerID) REFERENCES Customers (CustomerID)
)
------------------------------------------------
---7
select * from CreditCardTransactions
Create table CreditCardTransactions (
TransactionID INT PRIMARY KEY,
CardID INT ,
Merchant VARCHAR (50),
Amount DECIMAL(10,2),
Currency  VARCHAR (50),
Date DATE,
Status  VARCHAR (50),
FOREIGN KEY (CardID ) REFERENCES CreditCards (CardID)
)
------------------------------------------------
---8
select * from OnlineBankingUsers
Create table OnlineBankingUsers (
UserID INT PRIMARY KEY,
CustomerID INT,
UserName VARCHAR (50),
PasswordHarsh VARCHAR (50),
LastLogin DATE,
FOREIGN KEY (CustomerID ) REFERENCES Customers (CustomerID )
)
------------------------------------------------------------
---9
select * from BillPayments
Create table BillPayments (
PaymentID INT PRIMARY KEY,
CustomerID INT,
BillerName VARCHAR(50),
Amount DECIMAL(10,2),
Date DATE,
Status VARCHAR(50),
FOREIGN KEY (CustomerID ) REFERENCES Customers (CustomerID)
)
----------------------------------------------------------
---10
select * from MobileBankingTransactions
Create table MobileBankingTransactions (
TransactionID INT PRIMARY KEY,
CustomerID INT,
DeviceID INT,
AppVersion VARCHAR(50),
TransactionType VARCHAR(50),
Amount DECIMAL(10,2),
Date DATE,
FOREIGN KEY (CustomerID) REFERENCES Customers (CustomerID)
)
-----------------------------------------------------------
---11
select * from Loans;

Create table Loans (
LoanID INT PRIMARY KEY,
CustomerID INT,
LoanType VARCHAR(50),
Amount DECIMAL(10,2),
InterestRate VARCHAR(50),
StartDate DATE,
EndDate DATE,
Status VARCHAR(50)
FOREIGN KEY (CustomerID ) REFERENCES Customers (CustomerID )
)

------------------------------------------------------------------
—-12
select * from LoanPayments
Create table LoanPayments (
PaymentID INT PRIMARY KEY,
LoanID INT,
AmountPaid DECIMAL(10,2),
PaymentDate DATE,
RemainingBalance VARCHAR(50),
FOREIGN KEY (LoanID) REFERENCES Loans (LoanID)
)
------------------------------------------------------------
---13
select * from CreditScores
Create table CreditScores (
CustomerID INT,
CreditScore VARCHAR(50),
UpdatedAt VARCHAR(50),
FOREIGN KEY (CustomerID) REFERENCES Customers (CustomerID)
)
-----------------------------------------------------------
---14
select * from DebtCollection
Create table DebtCollection (
DebtID INT PRIMARY KEY,
CustomerID INT,
AmountDue DECIMAL(10,2),
DueDate DATE,
CollectorAssiged VARCHAR(50),
FOREIGN KEY (CustomerID) REFERENCES Customers (CustomerID)
)
----------------------------------------------------------
---15
select * from KYC
Create table KYC (
KYCID INT PRIMARY KEY,
CustomerID INT,
DocumentType VARCHAR(50),
DocumentNumber VARCHAR(50),
VerifiedBy VARCHAR(50),
FOREIGN KEY (CustomerID) REFERENCES Customers (CustomerID)
)
-----------------------------------------------------------
---16
SELECT * FROM FraudDetection

Create table FraudDetection (
FraudID INT PRIMARY KEY,
CustomerID INT,
TransactionID INT,
RiskLevel VARCHAR(50),
ReportedDate DATE
FOREIGN KEY (CustomerID) REFERENCES Customers (CustomerID),
FOREIGN KEY (TransactionID) REFERENCES Transactions (TransactionID)
)

---------------------------------------------------------------
—-17
SELECT * FROM AMLCases
Create table AMLCases (
CaseID INT PRIMARY KEY,
CustomerID INT,
CaseType VARCHAR(50),
Status VARCHAR(50),
InvertigatorID INT,
FOREIGN KEY (CustomerID) REFERENCES Customers (CustomerID)
)
--------------------------------------------------------------------
---18
SELECT * FROM RegulatoryReports
Create table RegulatoryReports (
ReportID INT PRIMARY KEY,
ReportType VARCHAR(50),
SubmissionDate DATE
)
-----------------------------------------------------------
---19
SELECT * FROM Departments

Create table Departments (
DepartmentID INT PRIMARY KEY, 
DepartmentName VARCHAR(50), 
ManagerID INT,
FOREIGN KEY (ManagerID) REFERENCES Employees (EmployeeID)
)


?

-------------------------------------------------------------
---20
SELECT * FROM Salaries
Create table Salaries (
SalaryID INT PRIMARY KEY, 
EmployeeID INT,
BaseSalary DECIMAL(10,2) , 
Bonus VARCHAR(50), 
Deductions DECIMAL(10,2), 
PaymentDate DATE
FOREIGN KEY (EmployeeID ) REFERENCES Employees (EmployeeID )
)
---------------------------------------------------------------
---21
SELECT * FROM EmployeeAttendance
Create table EmployeeAttendance (
AttendanceID INT PRIMARY KEY, 
EmployeeID INT,
CheckInTime DATE, 
CheckOutTime DATE, 
TotalHours DECIMAL(10,2),
FOREIGN KEY (EmployeeID) REFERENCES Employees (EmployeeID)
)
------------------------------------------------------------------
---22
SELECT * FROM Investments

Create table Investments (
InvestmentID INT PRIMARY KEY, 
CustomerID INT,
InvestmentType VARCHAR(50), 
Amount DECIMAL(10,2), 
ROI VARCHAR(50),
MaturityDate DATE,
FOREIGN KEY (CustomerID) REFERENCES Customers (CustomerID)
)
----------------------------------------------------------------
---23
SELECT * FROM StockTradingAccounts

Create table StockTradingAccounts (
AccountID INT PRIMARY KEY, 
CustomerID INT,
BrokerageFirm VARCHAR(50),
TotalInvested VARCHAR(50),
CurrentValue VARCHAR(50),
FOREIGN KEY (CustomerID) REFERENCES Customers (CustomerID)
)
-------------------------------------------------------------
---24
SELECT * FROM  ForeignExchange
Create table ForeignExchange (
FXID INT PRIMARY KEY, 
CustomerID INT,
CurrencyPair VARCHAR(50), 
ExchangeRate DECIMAL(10,2), 
AmountExchanged DECIMAL(10,2)
FOREIGN KEY (CustomerID) REFERENCES Customers (CustomerID)
)
---------------------------------------------------------------
---25
SELECT * FROM InsurancePolicies
Create table InsurancePolicies (
PolicyID INT PRIMARY KEY, 
CustomerID INT,
InsuranceType VARCHAR(50), 
PremiumAmount DECIMAL(10,2), 
CoverageAmount DECIMAL(10,2)
FOREIGN KEY (CustomerID) REFERENCES Customers (CustomerID)
)
--------------------------------------------------------------
---26
SELECT * FROM Claims
Create table Claims (
ClaimID INT PRIMARY KEY, 
PolicyID INT,
ClaimAmount DECIMAL(10,2), 
Status VARCHAR(50), 
FiledDate DATE,
FOREIGN KEY (PolicyID) REFERENCES InsurancePolicies (PolicyID)
)
----------------------------------------------------------------
---27
SELECT * FROM UserAccessLogs

Create table UserAccessLogs (
LogID INT PRIMARY KEY, 
UserID INT, 
ActionType VARCHAR(50), 
Timestamp VARCHAR(50),
FOREIGN KEY (UserID) REFERENCES OnlineBankingUsers (UserID)
)
-------------------------------------------------------------------
---28
SELECT * FROM CyberSecurityIncidents
Create table CyberSecurityIncidents (
IncidentID INT PRIMARY KEY,
AffectedSystem VARCHAR(50), 
ReportedDate DATE, 
ResolutionStatus VARCHAR(50)
)
--------------------------------------------------
---29
SELECT * FROM Merchants

Create table Merchants (
MerchantID INT PRIMARY KEY, 
MerchantName VARCHAR(50), 
Industry VARCHAR(50), 
Location VARCHAR(50), 
CustomerID INT,
FOREIGN KEY (CustomerID) REFERENCES Customers (CustomerID)
)
-----------------------------------------------------
---30
SELECT * FROM MerchantTransactions
Create table MerchantTransactions (
TransactionID INT PRIMARY KEY,
MerchantID INT,
Amount DECIMAL(10,2),
PaymentMethod VARCHAR(50),
Date DATE,
FOREIGN KEY (MerchantID) REFERENCES Merchants (MerchantID)
)
---------------------------------------------------------------------------------
----Queries

--1.Total 3 customers with highest total balance accross all accounts
select * from Accounts
select * from Customers

select TOP 3 
      a.customerID,
	  c.Fullname,
	  sum(a.balance) as Totalbalance
   from Accounts a
   join Customers c
   on a.customerID = c.CustomerID
   group by a.CustomerID,c.Fullname
   order by Totalbalance desc

--2.Find customers who have more than 1 active loan
select * from Loans
select * from Customers

 select  t.CustomerID, c.Fullname, t.loancount, 'Active' as Status
   from (
   select l.CustomerID,
          count(l.LoanID) as loancount
		  from Loans l
		   where l.Status = 'Active'
		  group by l.CustomerID
		        having count( l.LoanID) > 1
		  )t
			join Customers c
			on t.CustomerID = c.CustomerID

---3.Transactions that were flagges as fraudulent
select * from Transactions
select * from FraudDetection

select t.TransactionID, t.AccountID, t.ReferenceNumber, f.FraudID, f.CustomerID, f.Risklevel
  from Transactions t
  join FraudDetection f
  on t.TransactionID = f.TransactionID
  where f.Risklevel in ('High')



---4. Total loan amount issued per Branch
select * from Branches
select * from Loans
select * from Accounts

; with LoanCTE as (
   select l.LoanID, a.CustomerID, l.Amount, a.BranchID
   from Loans l
   join Accounts a
   on a.CustomerID = l.CustomerID
   join Branches b
   on a.BranchID = b.BranchID)
        select BranchID, 
	         sum(Amount) as total_per_branch 
		from LoanCTE
	    group by BranchID


---5. Customers who made multiple large transactions(above $10,000) within a short time frame(less than 1h apart)
select * from Transactions
order by Accountid
select * from Accounts
select * from Customers

	; with cte as (
	   select t.TransactionID, 
              t.Amount, 
			  t.Date,
			  a.CustomerID
			  from Transactions t
			  join Accounts a
			  on t.AccountID =a.AccountID
			  join Customers c
			  on a.CustomerID = c.CustomerID),
	  littleCTE as
    (select *, 
	       lag(date) over (partition by CustomerID order by date) as oldingi_vaqt
		   from cte
	  where amount > 10000 )
	  select *,
	  datediff(MINUTE, oldingi_vaqt, date) as minutediff 
	  from littleCTE
	  where datediff(MINUTE, oldingi_vaqt, date) < 60



---6. Customers who have made trasactions from different countries within 10 minutes, common red flag for fraud 
select * from Accounts
select * from Transactions
select * from Merchants

    ;with extroCTE as (
    select a.AccountID, 
	       a.CustomerID, 
		   t.TransactionID, 
		   t.Date ,
           m.Location, 
		   m.MerchantID
    from Accounts a
    join Transactions t on a.AccountID = t.AccountID
    join Merchants m on m.CustomerID = a.CustomerID),
     subCTE as (
       select *,
          lag(Date) over ( partition by CustomerID order by Date, TransactionID, MerchantID) as oldingi_time,
          lag(Location) over (partition by CustomerID order by Date, TransactionID, MerchantID) as oldingi_location
       from extroCTE)
      select *,
       datediff (minute, oldingi_time, Date) as minutediff
from subCTE
where oldingi_time is not null
  and datediff (minute, oldingi_time, Date) <= 10
  and Location <> oldingi_location;


   select a.AccountID, a.CustomerID, t.TransactionID, t.Date, m.Location, m.MerchantID
   from Accounts a
   join Transactions t
   on a.AccountID = t.AccountID
   join Merchants m
   on m.CustomerID = a.CustomerID
   order by CustomerID

















