-- Run only in a dedicated demo database. This reset drops dbo.Customer if it exists.
IF OBJECT_ID('dbo.Customer', 'U') IS NOT NULL
    DROP TABLE dbo.Customer;
GO

CREATE TABLE dbo.Customer (
    CustomerID INT NOT NULL PRIMARY KEY,
    CustomerName VARCHAR(80) NOT NULL,
    Email VARCHAR(120) NOT NULL,
    Points INT NOT NULL
);
GO

INSERT INTO dbo.Customer (CustomerID, CustomerName, Email, Points)
VALUES
    (101, 'Alex', 'alex@example.com', 120),
    (102, 'Sam', 'sam@example.com', 200);
GO

SELECT CustomerID, CustomerName, Email, Points
FROM dbo.Customer
ORDER BY CustomerID;
GO

-- Cache synchronization example: update the durable SQL record first.
UPDATE dbo.Customer
SET Points = 135
WHERE CustomerID = 101;
GO

SELECT CustomerID, CustomerName, Points
FROM dbo.Customer
WHERE CustomerID = 101;
GO

-- Then switch to the Redis connection and run these Redis commands there:
-- Refresh the customer:101 hash and demo:leaderboard entry as shown in instructions.txt.
-- SQL Server and Redis are separate connections; this sample shows a manual refresh,
-- not an automatic synchronization service.
