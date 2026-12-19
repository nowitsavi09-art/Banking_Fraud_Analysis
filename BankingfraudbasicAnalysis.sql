
USE BankingFraudDB;


-------------------------------------------Transaction Analysis query---------------------------------------------------------------------------



-------------------Let's count how many transactions we inserted


SELECT COUNT(*) AS TotalTransactions FROM Transactions.TransactionDetails

-------------------Let's See How many transactions belong to each status


SELECT 
    TransactionStatus,
    COUNT(*) AS TotalTransactions
FROM Transactions.TransactionDetails
Group by  TransactionStatus

--Let's See How many transactions each account made


SELECT
    AccountID,
    COUNT(*) AS TotalTransactions
FROM Transactions.TransactionDetails
GROUP BY AccountID
ORDER BY AccountID



-------------------- Let's calculate transaction count, total amount, maximum amount, minimum amount and average amount for each account


SELECT
AccountID,
    COUNT(*) AS TotalTransactions,
    SUM(Amount) AS TotalAmount,
    AVG(Amount) AS AverageAmount,
    MAX(Amount) AS MaximumAmount,
    MIN(Amount) AS MininumAmount
FROM Transactions.TransactionDetails
GROUP BY AccountID
ORDER BY TotalAmount DESC; 

------------------------Let's find that account that made more than two transactions
SELECT 
   AccountID,
    COUNT(*) AS TotalTransactions
    FROM Transactions.TransactionDetails
    GROUP BY AccountID
    HAVING COUNT(*) > 2
    ORDER BY TotalTransactions DESC

-- ---------------------Let's Identify accounts whose total successful transaction amount exceeds rs 50000
SELECT 
    AccountID,
    COUNT(*) AS TotalTransactions,
    SUM(Amount) AS TotalSuccessfulAmount
FROM Transactions.TransactionDetails
WHERE TransactionStatus = 'Success'
GROUP BY AccountID
HAVING SUM(Amount) > 50000
ORDER BY TotalSuccessfulAmount DESC;

SELECT * FROM Transactions.TransactionDetails

--------------------------Let's count the number of transactions for each channelID

SELECT 
    ChannelID,
    COUNT(*) AS TotalTransactions
    FROM Transactions.TransactionDetails
    GROUP BY ChannelID

--------------------------Let's calculate The total transaction amount for each AccountID
SELECT
    AccountID,
    SUM(Amount) AS TotalTransactionAmount
    FROM Transactions.TransactionDetails
    GROUP BY AccountID
    ORDER BY TotalTransactionAmount DESC

    SELECT * FROM Transactions.TransactionDetails

----------------------------Let's Find the accounts with more than one failed transaction.

SELECT
    AccountID,
    COUNT(*) AS NumberOfAccountWithFailedTransactions
    FROM Transactions.TransactionDetails
    WHERE TransactionStatus = 'Failed'
    GROUP BY AccountID
    HAVING COUNT(*) > 2



----------------------------------/* Display all critical severity alerts.*/

SELECT * FROM Fraud.FraudAlerts
Where Severity = 'Critical'


------------------------------------Display alerts with a RiskScore greater than 80


SELECT * FROM Fraud.FraudAlerts
WHERE RiskScore > 80

------------------------------------Count the number of alerts for each severity


SELECT 
   Severity,
COUNT(*) AS TotalNumberOfAlert
FROM Fraud.FraudAlerts
GROUP BY Severity
ORDER BY TotalNumberOfAlert

--------------------------------------Display all unresolve alerts


SELECT * FROM Fraud.FraudAlerts
WHERE AlertStatus IN ('Open', 'Under Review', 'False Positive')

--------------------------------------Find all alerts  having a RsikScore between 60 and 90


SELECT * FROM Fraud.FraudAlerts
Where RiskScore BETWEEN 60 and 90

--------------------------------------Find total number of alerts having AlertStatus = 'Open'


SELECT 
    COUNT(*) AS TotalNumberOFAlert
    FROM Fraud.FraudAlerts
    WHERE AlertStatus = 'Open'

-- -------------------------------------Display AlertType and average RiskScore for each alert type ordered by average RiskScore from highest to lowest
SELECT * FROM Fraud.FraudAlerts
SELECT
    AlertType,
    AVG(RiskScore) AS AverageRiskScore
    FROM Fraud.FraudAlerts
    GROUP BY AlertType
    ORDER BY AverageRiskScore DESC


----------------------------------------- Display all investigations having InvestigationStatus = 'Completed'
SELECT
    *
    FROM Fraud.Investigations
     Where InvestigationStatus = 'Completed'