/*
02 - SQL BASIC COMMANDS PRACTICE
Database system: Microsoft SQL Server (T-SQL)

Read each comment before running the command.
Run the sections in order.
The TRUNCATE and DROP examples are at the end because they remove data.
*/

-- OPTIONAL CLEANUP:
-- If you already ran this practice script and want to start again,
-- uncomment and run this line first:
-- DROP TABLE IF EXISTS dbo.Employees_BasicCommands;

-- 1. CREATE TABLE
-- Creates a new empty table.
CREATE TABLE dbo.Employees_BasicCommands (
    EmployeeID INT PRIMARY KEY,
    EmployeeName VARCHAR(50),
    Age INT,
    City VARCHAR(50)
);

-- 2. INSERT
-- Adds three new rows to the table.
INSERT INTO dbo.Employees_BasicCommands
    (EmployeeID, EmployeeName, Age, City)
VALUES
    (1, 'Arun', 22, 'Karur'),
    (2, 'Priya', 23, 'Chennai'),
    (3, 'Ravi', 21, 'Coimbatore');

-- 3. SELECT
-- Displays all columns and rows.
SELECT *
FROM dbo.Employees_BasicCommands;

-- Displays only the employee name and city.
SELECT EmployeeName, City
FROM dbo.Employees_BasicCommands;

-- WHERE displays only rows that match the condition.
SELECT *
FROM dbo.Employees_BasicCommands
WHERE Age > 21;

-- 4. UPDATE
-- Changes the city only for the employee whose ID is 1.
UPDATE dbo.Employees_BasicCommands
SET City = 'Salem'
WHERE EmployeeID = 1;

-- Check the changed row.
SELECT *
FROM dbo.Employees_BasicCommands
WHERE EmployeeID = 1;

-- 5. DELETE
-- Removes only the employee whose ID is 3.
DELETE FROM dbo.Employees_BasicCommands
WHERE EmployeeID = 3;

-- Check the remaining rows.
SELECT *
FROM dbo.Employees_BasicCommands;

-- 6. ALTER TABLE
-- Adds a new Email column to the existing table.
ALTER TABLE dbo.Employees_BasicCommands
ADD Email VARCHAR(100);

-- The new Email column is NULL for existing rows.
SELECT *
FROM dbo.Employees_BasicCommands;

-- 7. TRUNCATE TABLE
-- WARNING: Removes ALL rows, but keeps the table structure.
-- Run this only after you have finished practising SELECT/UPDATE/DELETE.
TRUNCATE TABLE dbo.Employees_BasicCommands;

-- The table still exists, but it contains zero rows.
SELECT *
FROM dbo.Employees_BasicCommands;

-- You can insert data again after TRUNCATE.
INSERT INTO dbo.Employees_BasicCommands
    (EmployeeID, EmployeeName, Age, City)
VALUES
    (4, 'Meena', 22, 'Madurai');

SELECT *
FROM dbo.Employees_BasicCommands;

-- 8. DROP TABLE
-- WARNING: Removes the table itself and all its data.
-- Run this only when you have finished the practice.
DROP TABLE dbo.Employees_BasicCommands;

-- The table no longer exists, so do not run SELECT on it afterward.
