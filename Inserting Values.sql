
USE BankingFraudDB;


---------------------------------------------------  Inserting Values in Branches Table--------------------------------------------------------------



INSERT INTO Banking.Branches
(
    BranchID,
    BranchName,
    IFSCCode,
    City,
    State,
    BranchAddress,
    ContactNumber
)
VALUES
(
    101,
    'Delhi Main Branch',
    'NTBK0000001',
    'Delhi',
    'Delhi',
    'Connaught Place, New Delhi',
    '9876500001'
),
(
    102,
    'Lucknow Central Branch',
    'NTBK0000002',
    'Lucknow',
    'Uttar Pradesh',
    'Hazratganj, Lucknow',
    '9876500002'
),
(
    103,
    'Mumbai Main Branch',
    'NTBK0000003',
    'Mumbai',
    'Maharashtra',
    'Fort Area, Mumbai',
    '9876500003'
),
(
    104,
    'Bengaluru Central Branch',
    'NTBK0000004',
    'Bengaluru',
    'Karnataka',
    'MG Road, Bengaluru',
    '9876500004'
),
(
    105,
    'Jaipur Main Branch',
    'NTBK0000005',
    'Jaipur',
    'Rajasthan',
    'MI Road, Jaipur',
    '9876500005'
);

--Retrieve the inserted records
SELECT * FROM Banking.Branches


-----------------------------------------------------Inserting values in Customers table-------------------------------------------------------------

INSERT INTO Banking.Customers
(
    FirstName,
    LastName,
    Gender,
    DateOfBirth,
    Email,
    PhoneNumber,
    Address,
    City,
    State,
    BranchID,
    RegistrationDate,
    CustomerStatus
)
VALUES
(
    'Rahul',
    'Sharma',
    'Male',
    '1995-06-15',
    'rahul.sharma@example.com',
    '9876501001',
    'Connaught Place',
    'Delhi',
    'Delhi',
    101,
    '2023-01-10',
    'Active'
),
(
    'Priya',
    'Verma',
    'Female',
    '1998-03-22',
    'priya.verma@example.com',
    '9876501002',
    'Hazratganj',
    'Lucknow',
    'Uttar Pradesh',
    102,
    '2023-02-15',
    'Active'
),
(
    'Amit',
    'Kumar',
    'Male',
    '1990-11-08',
    'amit.kumar@example.com',
    '9876501003',
    'Karol Bagh',
    'Delhi',
    'Delhi',
    101,
    '2023-03-20',
    'Active'
),
(
    'Neha',
    'Singh',
    'Female',
    '1997-09-12',
    'neha.singh@example.com',
    '9876501004',
    'Fort Area',
    'Mumbai',
    'Maharashtra',
    103,
    '2023-04-05',
    'Active'
),
(
    'Arjun',
    'Mehta',
    'Male',
    '1988-02-25',
    'arjun.mehta@example.com',
    '9876501005',
    'MI Road',
    'Jaipur',
    'Rajasthan',
    105,
    '2023-05-12',
    'Active'
),
(
    'Sneha',
    'Patel',
    'Female',
    '1996-07-18',
    'sneha.patel@example.com',
    '9876501006',
    'MG Road',
    'Bengaluru',
    'Karnataka',
    104,
    '2023-06-25',
    'Active'
),
(
    'Vikram',
    'Reddy',
    'Male',
    '1985-12-03',
    'vikram.reddy@example.com',
    '9876501007',
    'Whitefield',
    'Bengaluru',
    'Karnataka',
    104,
    '2023-07-15',
    'Active'
),
(
    'Ananya',
    'Gupta',
    'Female',
    '1999-04-09',
    'ananya.gupta@example.com',
    '9876501008',
    'Dwarka',
    'Delhi',
    'Delhi',
    101,
    '2023-08-10',
    'Active'
),
(
    'Rohit',
    'Malhotra',
    'Male',
    '1992-10-30',
    'rohit.malhotra@example.com',
    '9876501009',
    'Gomti Nagar',
    'Lucknow',
    'Uttar Pradesh',
    102,
    '2023-09-18',
    'Inactive'
),
(
    'Kavita',
    'Joshi',
    'Female',
    '1994-01-14',
    'kavita.joshi@example.com',
    '9876501010',
    'Andheri',
    'Mumbai',
    'Maharashtra',
    103,
    '2023-10-22',
    'Active'
);
GO

SELECT * FROM Banking.Customers


---------------------------------------------------- Inserting Values in Accounts table------------------------------------------------------

 
  INSERT INTO Banking.Accounts
(
    AccountNumber,
    CustomerID,
    BranchID,
    AccountType,
    Balance,
    OpenDate,
    AccountStatus
)
VALUES
-- Rahul Sharma: Two accounts
(
    'NTB0000000001',
    1001,
    101,
    'Savings',
    85000.00,
    '2023-01-15',
    'Active'
),
(
    'NTB0000000002',
    1001,
    101,
    'Salary',
    125000.00,
    '2023-02-01',
    'Active'
),

-- Priya Verma
(
    'NTB0000000003',
    1002,
    102,
    'Savings',
    65000.00,
    '2023-02-20',
    'Active'
),

-- Amit Kumar: Two accounts
(
    'NTB0000000004',
    1003,
    101,
    'Savings',
    45000.00,
    '2023-03-25',
    'Active'
),
(
    'NTB0000000005',
    1003,
    101,
    'Current',
    250000.00,
    '2023-04-10',
    'Active'
),

-- Neha Singh
(
    'NTB0000000006',
    1004,
    103,
    'Savings',
    95000.00,
    '2023-04-10',
    'Active'
),

-- Arjun Mehta
(
    'NTB0000000007',
    1005,
    105,
    'Salary',
    110000.00,
    '2023-05-20',
    'Active'
),

-- Sneha Patel
(
    'NTB0000000008',
    1006,
    104,
    'Savings',
    72000.00,
    '2023-06-30',
    'Active'
),

-- Vikram Reddy
(
    'NTB0000000009',
    1007,
    104,
    'Current',
    350000.00,
    '2023-07-20',
    'Active'
),

-- Ananya Gupta
(
    'NTB0000000010',
    1008,
    101,
    'Savings',
    55000.00,
    '2023-08-15',
    'Active'
),

-- Rohit Malhotra
(
    'NTB0000000011',
    1009,
    102,
    'Savings',
    12000.00,
    '2023-09-25',
    'Dormant'
),

-- Kavita Joshi
(
    'NTB0000000012',
    1010,
    103,
    'Savings',
    88000.00,
    '2023-10-25',
    'Active'
);
GO




------------------------------------------------TransactionChannels---------------------------------------------------------------------------------

 INSERT INTO Transactions.TransactionChannels
    (ChannelID, ChannelName)
VALUES
    (1, 'ATM'),
    (2, 'UPI'),
    (3, 'Mobile Banking'),
    (4, 'Internet Banking'),
    (5, 'NEFT'),
    (6, 'RTGS'),
    (7, 'IMPS'),
    (8, 'Bank Branch');
GO



------------------------------------------------Inserting Values in TransactionDetails Table--------------------------------------------------------- 


INSERT INTO Transactions.TransactionDetails
(
    AccountID,
    ChannelID,
    TransactionType,
    Amount,
    TransactionDateTime,
    TransactionStatus,
    CounterpartyAccount,
    Location,
    Description
)
VALUES
-- Normal transactions
(5001, 2, 'Debit', 1500.00, '2023-11-01 09:15:00',
 'Success', NULL, 'Delhi', 'UPI shopping payment'),

(5003, 1, 'Debit', 2000.00, '2023-11-01 10:30:00',
 'Success', NULL, 'Lucknow', 'ATM cash withdrawal'),

(5004, 3, 'Debit', 3500.00, '2023-11-02 11:00:00',
 'Success', NULL, 'Delhi', 'Mobile banking payment'),

(5006, 4, 'Credit', 25000.00, '2023-11-02 12:30:00',
 'Success', NULL, 'Mumbai', 'Salary credit'),

(5008, 2, 'Debit', 850.00, '2023-11-03 14:20:00',
 'Success', NULL, 'Bengaluru', 'UPI food payment'),

-- Large transactions
(5005, 5, 'Debit', 75000.00, '2023-11-04 10:00:00',
 'Success', 'NTB0000000007', 'Delhi', 'NEFT transfer'),

(5009, 6, 'Debit', 180000.00, '2023-11-04 11:30:00',
 'Success', 'NTB0000000012', 'Bengaluru', 'RTGS transfer'),

(5002, 7, 'Debit', 95000.00, '2023-11-05 15:45:00',
 'Success', 'NTB0000000003', 'Delhi', 'IMPS transfer'),

-- Rapid transactions from account 5001
(5001, 2, 'Debit', 5000.00, '2023-11-06 09:00:00',
 'Success', NULL, 'Delhi', 'UPI payment 1'),

(5001, 2, 'Debit', 6500.00, '2023-11-06 09:02:00',
 'Success', NULL, 'Delhi', 'UPI payment 2'),

(5001, 2, 'Debit', 7200.00, '2023-11-06 09:04:00',
 'Success', NULL, 'Delhi', 'UPI payment 3'),

(5001, 2, 'Debit', 8100.00, '2023-11-06 09:06:00',
 'Success', NULL, 'Delhi', 'UPI payment 4'),

-- Unusual location examples
(5007, 3, 'Debit', 12000.00, '2023-11-07 08:00:00',
 'Success', NULL, 'Jaipur', 'Mobile banking payment'),

(5007, 3, 'Debit', 18000.00, '2023-11-07 08:15:00',
 'Success', NULL, 'Mumbai', 'Mobile banking payment'),

-- Failed transactions
(5003, 2, 'Debit', 10000.00, '2023-11-08 10:00:00',
 'Failed', NULL, 'Lucknow', 'UPI payment failed'),

(5003, 2, 'Debit', 10000.00, '2023-11-08 10:02:00',
 'Failed', NULL, 'Lucknow', 'UPI payment retry'),

(5003, 2, 'Debit', 10000.00, '2023-11-08 10:04:00',
 'Failed', NULL, 'Lucknow', 'UPI payment retry'),

-- Internal transfer examples
(5004, 8, 'Transfer', 15000.00, '2023-11-09 12:00:00',
 'Success', 'NTB0000000005', 'Delhi', 'Internal bank transfer'),

(5005, 8, 'Transfer', 15000.00, '2023-11-09 12:05:00',
 'Success', 'NTB0000000004', 'Delhi', 'Internal bank transfer'),

-- Pending transaction
(5010, 4, 'Debit', 22000.00, '2023-11-10 16:30:00',
 'Pending', NULL, 'Delhi', 'Internet banking payment pending');
GO

SELECT * FROM Transactions.TransactionDetails ORDER BY TransactionID





-------------------------------------- Inserting Values in FraudAlerts Table ------------------------------------------------------------------

INSERT INTO Fraud.FraudAlerts
(
    TransactionID,
    AlertType,
    Severity,
    RiskScore,
    AlertDescription,
    AlertStatus,
    AlertDateTime
)
VALUES
(9002, 'Large Transaction', 'High', 85,
 'Transaction amount is unusually high.',
 'Open', '2026-12-10 10:15:00'),

(9003, 'Rapid Transactions', 'Critical', 95,
 'Multiple transactions detected within a short time.',
 'Under Review', '2026-12-10 10:20:00'),

(9004, 'Unusual Location', 'High', 80,
 'Transaction detected from an unusual location.',
 'Open', '2026-12-10 11:00:00'),

(9005, 'Repeated Failed Attempts', 'Medium', 65,
 'Multiple failed transaction attempts detected.',
 'Open', '2026-12-10 11:30:00'),

(9006, 'Unusual Spending Pattern', 'High', 88,
 'Spending activity differs from normal behavior.',
 'Under Review', '2026-12-10 12:00:00'),

(9007, 'Large Transaction', 'Critical', 98,
 'High-value transaction requires investigation.',
 'Open', '2026-12-10 12:30:00'),

(9008, 'Unusual Location', 'Medium', 60,
 'Transaction location requires verification.',
 'Resolved', '2026-12-10 13:00:00'),

(9009, 'Internal Transfer', 'Medium', 55,
 'Internal account transfer flagged for review.',
 'False Positive', '2026-12-10 14:00:00');

SELECT * FROM Fraud.FraudAlerts



------------------------------------------------Inserting Values in table------------------------------------------------------------------





INSERT INTO Fraud.Investigations
(
    AlertID,
    InvestigatorName,
    InvestigationDate,
    InvestigationResult,
    InvestigationNotes,
    InvestigationStatus
)
VALUES
(1, 'Rahul Sharma', '2026-12-11',
 'Confirmed Fraud',
 'Unauthorized high value transaction detected.',
 'Completed'),

(2, 'Priya Verma', '2026-12-11',
 NULL,
 'Checking multiple rapid transactions.',
 'In Progress'),

(3, 'Amit Kumar', '2026-12-12',
 'Confirmed Fraud',
 'Transaction originated from suspicious location.',
 'Completed'),

(4, 'Neha Singh', '2026-12-12',
 NULL,
 'Verifying repeated failed transaction attempts.',
 'Open'),

(5, 'Vikas Gupta', '2026-12-13',
 'Legitimate Transaction',
 'Customer confirmed the unusual spending.',
 'Completed'),

(6, 'Anjali Mehta', '2026-12-13',
 NULL,
 'Reviewing high value transaction documents.',
 'In Progress'),

(7, 'Rohit Verma', '2026-12-14',
 'Legitimate Transaction',
 'Customer verified the transaction.',
 'Completed'),

(8, 'Sneha Patel', '2026-12-14',
 'Inconclusive',
 'Insufficient evidence to determine the transaction status.',
 'Completed');


 SELECT * FROM Fraud.Investigations
