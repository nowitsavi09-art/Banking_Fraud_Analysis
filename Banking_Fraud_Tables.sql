

-- Creating the banking fraud detection database

USE master;
GO
IF DB_ID('BankingFraudDB') IS NULL
BEGIN
	CREATE DATABASE BankingFraudDB;
END;
Go



--Selecting our project database

USE BankingFraudDB;
GO

--Verify database creation

SELECT
	name,
	create_date
FROM sys.databases
WHERE name = 'BankingFraudDB'

--------------------Creating Schema---------------------------------


--Creating Banking Schema

CREATE SCHEMA Banking;
GO

--Create Transactions Schema

CREATE SCHEMA Transactions;
GO

--Create Fraud Schema

CREATE SCHEMA Fraud;
GO

--Verify Schem creation

SELECT 
	name AS SchemaName,
	schema_id AS SchemaID FROM sys.schemas
WHERE name IN ('Banking',  'Fraud', 'Transactions');

--------------------------Creating Tables---------------------------------

-- Creating Branches table in Banking schema


CREATE TABLE Banking.Branches
(
 BranchID INT NOT NULL ,
 BranchName VARCHAR(100),
 IFSCCode CHAR(11) NOT NULL,
 City VARCHAR(50) NOT NULL,
 State VARCHAR(50) NOT NULL,
 Country VARCHAR(50) NOT NULL DEFAULT 'India',
 BranchAddress VARCHAR(200) NOT NULL,
 ContactNumber VARCHAR(15) NOT NULL,
 CreatedAt DATETIME2 NOT NULL
	DEFAULT SYSDATETIME(),
CONSTRAINT PK_Branches
	 PRIMARY KEY (BranchID),
CONSTRAINT UQ_Branches_IFSC
	UNIQUE (IFSCCode)
);
GO



--Verify table creation 


SELECT * FROM INFORMATION_SCHEMA.COLUMNS
WHERE TABLE_SCHEMA = 'Banking'
	AND TABLE_NAME = 'Branches';


----------Creating Customers table----------------------------

CREATE TABLE Banking.Customers
(
 CustomerID INT IDENTITY(1001,1) NOT NULL,
 FirstName VARCHAR(50) NOT NULL,
 LastName VARCHAR(50) NOT NULL,
 Gender VARCHAR(10) NOT NULL,
 DateOfBirth DATE NOT NULL,
 Email VARCHAR(100) NOT NULL,
 PhoneNumber VARCHAR(15) NOT NULL,
 Address VARCHAR(200) NOT NULL,
 City VARCHAR(50) NOT NULL,
 State VARCHAR(50) NOT NULL,
 Country VARCHAR(50) NOT NULL
    DEFAULT 'India',
BranchID INT NOT NULL,
RegistrationDate DATE NOT NULL
    DEFAULT CONVERT(DATE,SYSDATETIME()),
CustomerStatus VARCHAR(20) NOT NULL
    DEFAULT 'Active',

------------Primary key

CONSTRAINT PK_Customers
    PRIMARY KEY(CustomerID),

------------Unique Constraint

CONSTRAINT UQ_Customers_Email
    UNIQUE(Email),

-------------Gender Validation-----

CONSTRAINT CK_Customers_Gender
CHECK(Gender IN ('Male', 'Female', 'Other')),

--------------Customer_Status validation-----

CONSTRAINT CK_Customers_Status
    CHECK(CustomerStatus IN ('Active', 'Inactive', 'Suspended')),

---------------------Data validation

CONSTRAINT CK_Customer_Dates
    CHECK(DateOfBirth < RegistrationDate),

-----------------------Foreign Key

CONSTRAINT FK_Customers_Branches
    FOREIGN KEY(BranchID)
    REFERENCES Banking.Branches(BranchID)
);
GO


--Checking Table Creation

SELECT * FROM INFORMATION_SCHEMA.COLUMNS
    WHERE TABLE_SCHEMA = 'Banking'
    AND TABLE_NAME = 'Customers'


--Creating Table Banking.Accounts

CREATE TABLE Banking.Accounts
(
 AccountID INT IDENTITY(5001,1) NOT NULL,
 AccountNumber VARCHAR(20) NOT NULL,
 CustomerID INT NOT NULL,
 BranchID INT NOT NULL,
 AccountType VARCHAR(20) NOT NULL,
 Balance DECIMAL(18,2) NOT NULL
    DEFAULT 0.00,
 OpenDate DATE NOT NULL,
AccountStatus VARCHAR(20) NOT NULL
    DEFAULT 'Active',
CREATEDAT DATETIME2 NOT NULL
    DEFAULT SYSDATETIME(),


-----------Primary key

CONSTRAINT PK_Accounts
    PRIMARY KEY (AccountID),

------------Unique Account Number

CONSTRAINT UQ_Accounts_AccountNumber
    UNIQUE (AccountNumber),


--------------AccountType Validation

CONSTRAINT CK_Accounts_AccountType
CHECK(AccountType IN ('Savings', 'Current', 'Salary')),


---------------Balance Validation

CONSTRAINT CK_Accounts_Balance
    CHECK(Balance >= 0),

----------------Account Status validation


CONSTRAINT CK_Account_Status
    CHECK( AccountStatus IN ('Active', 'Dormant', 'Frozen', 'Closed')),


--Customer Foreign key

CONSTRAINT FK_Accounts_Customers
    FOREIGN KEY (CustomerID)
    REFERENCES Banking.Customers(CustomerID),

--Branch Foreign key

CONSTRAINT FK_Account_Branches
    Foreign KEY (BranchID)
    REFERENCES Banking.Branches(BranchID)
);

--Verify Table creation 


SELECT 
    COLUMN_NAME,
    DATA_TYPE,
    CHARACTER_MAXIMUM_LENGTH,
    NUMERIC_PRECISION,
    NUMERIC_SCALE
    IS_NULLABLE
FROM INFORMATION_SCHEMA.COLUMNS
WHERE TABLE_SCHEMA = 'Banking'
    AND TABLE_NAME = 'Accounts'


--Create Table

CREATE TABLE Transactions.TransactionChannels
(
 ChannelID INT NOT NULL,
 ChannelName VARCHAR(50) NOT NULL,

 CONSTRAINT PK_TransactionChannels
    PRIMARY KEY (ChannelID),

CONSTRAINT UQ_TransactionChannels_ChannelName
    UNIQUE (ChannelName)
 );

 SELECT * FROM Transactions.TransactionChannels



SELECT * FROM Transactions.TransactionChannels
 
SELECT ChannelID, ChannelName FROM Transactions.TransactionChannels ORDER BY ChannelID;

---------------------------Creating Table-------------------------------------------------------

--Creating table Transactions.TransactionDetails


CREATE TABLE Transactions.TransactionDetails
(
 TransactionID INT IDENTITY(9001,1) NOT NULL,
 AccountID INT NOT NULL,
 ChannelID INT NOT NULL,
 TransactionType VARCHAR(20) NOT NULL,
 Amount DECIMAL(18,2) NOT NULL,
 TransactionDateTime DATETIME2 NOT NULL,
 TransactionStatus VARCHAR(20) NOT NULL,
 CounterpartyAccount VARCHAR(20) NULL,
 Location Varchar(100) NOT NULL,
 Description VARCHAR(200) NULL,

 CONSTRAINT PK_TransactionDetails
    PRIMARY KEY(TransactionID),


CONSTRAINT CK_TransactionDetails_Type
    CHECK (TransactionType IN ('Debit', 'Credit', 'Transfer')),


CONSTRAINT CK_TransactionDetails_Amount
    CHECK(Amount > 0),


CONSTRAINT CK_TransactionalDetails_Status
    CHECK(TransactionStatus IN ('Success', 'Failed', 'Pending')),


CONSTRAINT FK_TransactionalDetails_Accounts
    FOREIGN KEY (AccountID)
    REFERENCES Banking.Accounts(AccountID),


CONSTRAINT FK_TransactionDetails_Channels
    FOREIGN KEY(ChannelID)
    REFERENCES Transactions.TransactionChannels(ChannelID)
);


SELECT 
    TABLE_SCHEMA,
    TABLE_NAME FROM INFORMATION_SCHEMA.TABLES
    WHERE TABLE_SCHEMA = 'Transactions'
    AND TABLE_NAME = 'TransactionDetails'



--Creating Fraud.FraudAlerts table


CREATE TABLE Fraud.FraudAlerts
(
 AlertID INT IDENTITY(1,1),
 TransactionID  INT NOT NULL,
 AlertType VARCHAR(50) NOT NULL,
 Severity VARCHAR(20) NOT NULL,
 RiskScore INT NOT NULL,
 AlertDescription VARCHAR(300) NOT NULL,
 AlertStatus VARCHAR(300) NOT NULL
    DEFAULT 'Open',
AlertDateTime DATETIME2 NOT NULL
    DEFAULT GETDATE(),


CONSTRAINT PK_Fraud
    PRIMARY KEY(AlertID),

CONSTRAINT FK_FraudAlerts_TransactionDetails
    FOREIGN KEY (TransactionID)
    REFERENCES Transactions.TransactionDetails(TransactionID),

CONSTRAINT CK_FraudAlerts_Severity
    CHECK (Severity IN ('Low', 'Medium', 'High', 'Critical')),

CONSTRAINT CK_FraudAlerts_RiskScore
    CHECK(RiskScore BETWEEN 0 AND 100),

CONSTRAINT CK_FraudAlerts_Status
    CHECK (AlertStatus IN ('Open', 'Under Review', 'Resolved', 'False Positive'))
);

--------------  Some questions------------------




-- Here We are creating Fruad.Investigations Table


CREATE TABLE Fraud.Investigations
(
 InvestigationID INT IDENTITY(1,1),
 AlertID INT NOT NULL,
 InvestigatorName VARCHAR(100) NOT NULL,
 InvestigationDate DATE NOT NULL 
    DEFAULT GETDATE(),
 InvestigationResult VARCHAR(30) NULL,
 InvestigationNotes VARCHAR(500),
 InvestigationStatus VARCHAR(30) NOT NULL
    DEFAULT 'Open',

CONSTRAINT PK_FraudInvestigation
PRIMARY KEY (InvestigationID),

CONSTRAINT FK_Investigation_FraudAlerts
FOREIGN KEY (AlertID)
REFERENCES Fraud.FraudAlerts(AlertID),

CONSTRAINT CHK_Inverstigation_Result
CHECK (
 InvestigationResult IS NULL
 OR InvestigationResult IN ('Confirmed Fraud', 'Legitimate Transaction', 'Inconclusive')
),

CONSTRAINT CHK_Investigation_Status
CHECK (InvestigationStatus IN ('Open','In Progress', 'Completed'))
);


 
SELECT AlertID, TransactionID, AlertType, Severity
FROM Fraud.FraudAlerts


 -- Now let's combine FruadAlerts and Investigations
 
 
 SELECT
    FA.AlertID,
    FA.TransactionID,
    FA.AlertType,
    FA.Severity,
    FA.RiskScore,
    FI.InvestigatorName,
    FI.InvestigationResult,
    FI.InvestigationStatus
FROM Fraud.FraudAlerts FA
INNER JOIN Fraud.Investigations FI
    ON FA.AlertID = FI.AlertID;





