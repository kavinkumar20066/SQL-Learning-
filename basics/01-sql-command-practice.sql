/*
SQL BASICS — HANDS-ON PRACTICE
Dialect: Microsoft SQL Server (T-SQL)

How to use:
1. Open this file in SQL Server Management Studio (SSMS) or Azure Data Studio.
2. Select the statements you want to run, or run the script from top to bottom.
3. Read the comments before executing each section.

The script creates two sample tables in the current database.
*/

-- =========================================================
-- 1. DDL: CREATE TABLE
-- =========================================================

CREATE TABLE dbo.BasicDepartments (
    DepartmentID INT PRIMARY KEY,
    DepartmentName VARCHAR(100) NOT NULL UNIQUE
);

CREATE TABLE dbo.BasicStudents (
    StudentID INT PRIMARY KEY,
    StudentName VARCHAR(100) NOT NULL,
    Age INT CHECK (Age >= 16),
    City VARCHAR(100) DEFAULT 'Unknown',
    DepartmentID INT,
    CONSTRAINT FK_BasicStudents_Departments
        FOREIGN KEY (DepartmentID)
        REFERENCES dbo.BasicDepartments(DepartmentID)
);

-- View the table structure/data (tables are empty at this point).
SELECT * FROM dbo.BasicDepartments;
SELECT * FROM dbo.BasicStudents;

-- =========================================================
-- 2. DML: INSERT
-- =========================================================

INSERT INTO dbo.BasicDepartments (DepartmentID, DepartmentName)
VALUES
    (1, 'Computer Science'),
    (2, 'Information Technology'),
    (3, 'Artificial Intelligence');

INSERT INTO dbo.BasicStudents
    (StudentID, StudentName, Age, City, DepartmentID)
VALUES
    (101, 'Arun', 20, 'Karur', 1),
    (102, 'Priya', 21, 'Chennai', 2),
    (103, 'Ravi', 19, 'Coimbatore', 3),
    (104, 'Meena', 20, 'Karur', 1);

-- City is omitted for this row, so its DEFAULT value is used.
INSERT INTO dbo.BasicStudents
    (StudentID, StudentName, Age, DepartmentID)
VALUES
    (105, 'Kumar', 22, 2);

-- =========================================================
-- 3. DQL: SELECT
-- =========================================================

-- Display every column and row.
SELECT *
FROM dbo.BasicStudents;

-- Select only the columns you need.
SELECT StudentName, Age
FROM dbo.BasicStudents;

-- WHERE filters rows.
SELECT *
FROM dbo.BasicStudents
WHERE City = 'Karur';

-- Comparison operators.
SELECT *
FROM dbo.BasicStudents
WHERE Age >= 20;

-- AND: both conditions must be true.
SELECT *
FROM dbo.BasicStudents
WHERE Age >= 20 AND City = 'Karur';

-- OR: at least one condition must be true.
SELECT *
FROM dbo.BasicStudents
WHERE City = 'Karur' OR City = 'Chennai';

-- BETWEEN includes both boundary values.
SELECT *
FROM dbo.BasicStudents
WHERE Age BETWEEN 19 AND 21;

-- IN checks against a list of values.
SELECT *
FROM dbo.BasicStudents
WHERE City IN ('Karur', 'Chennai');

-- LIKE searches using a pattern. % means zero or more characters.
SELECT *
FROM dbo.BasicStudents
WHERE StudentName LIKE 'A%';

-- ORDER BY sorts the result.
SELECT *
FROM dbo.BasicStudents
ORDER BY Age DESC, StudentName ASC;

-- DISTINCT returns unique values.
SELECT DISTINCT City
FROM dbo.BasicStudents;

-- Aggregate functions calculate a result from multiple rows.
SELECT
    COUNT(*) AS TotalStudents,
    AVG(CAST(Age AS DECIMAL(5, 2))) AS AverageAge,
    MIN(Age) AS YoungestAge,
    MAX(Age) AS OldestAge
FROM dbo.BasicStudents;

-- GROUP BY creates one result group per city.
SELECT
    City,
    COUNT(*) AS StudentCount
FROM dbo.BasicStudents
GROUP BY City;

-- HAVING filters groups after GROUP BY.
SELECT
    City,
    COUNT(*) AS StudentCount
FROM dbo.BasicStudents
GROUP BY City
HAVING COUNT(*) >= 2;

-- =========================================================
-- 4. JOIN
-- =========================================================

-- INNER JOIN: only students with a matching department.
SELECT
    s.StudentID,
    s.StudentName,
    d.DepartmentName
FROM dbo.BasicStudents AS s
INNER JOIN dbo.BasicDepartments AS d
    ON s.DepartmentID = d.DepartmentID;

-- LEFT JOIN: all students, even if a department is not assigned.
SELECT
    s.StudentName,
    d.DepartmentName
FROM dbo.BasicStudents AS s
LEFT JOIN dbo.BasicDepartments AS d
    ON s.DepartmentID = d.DepartmentID;

-- =========================================================
-- 5. DML: UPDATE
-- =========================================================

-- Always inspect the WHERE condition before updating.
UPDATE dbo.BasicStudents
SET City = 'Salem'
WHERE StudentID = 105;

SELECT *
FROM dbo.BasicStudents
WHERE StudentID = 105;

-- =========================================================
-- 6. DML: DELETE
-- =========================================================

-- Deletes only the row matching this StudentID.
DELETE FROM dbo.BasicStudents
WHERE StudentID = 105;

-- Check that the row was deleted.
SELECT *
FROM dbo.BasicStudents
WHERE StudentID = 105;

-- WARNING: DELETE without WHERE removes every row in the table.
-- Do not run an unfiltered DELETE unless that is your intention.

-- =========================================================
-- 7. DDL: ALTER TABLE
-- =========================================================

-- Add a new column.
ALTER TABLE dbo.BasicStudents
ADD Email VARCHAR(150) NULL;

-- Read the table after changing its structure.
SELECT *
FROM dbo.BasicStudents;

-- =========================================================
-- 8. TCL: TRANSACTION, COMMIT, ROLLBACK
-- =========================================================

-- This example demonstrates ROLLBACK.
BEGIN TRANSACTION;

UPDATE dbo.BasicStudents
SET City = 'Temporary City'
WHERE StudentID = 101;

-- Within this transaction, the updated value is visible here.
SELECT *
FROM dbo.BasicStudents
WHERE StudentID = 101;

-- Cancel the uncommitted update.
ROLLBACK TRANSACTION;

-- The original city should be visible again.
SELECT *
FROM dbo.BasicStudents
WHERE StudentID = 101;

-- Separate example: COMMIT saves a change.
BEGIN TRANSACTION;

UPDATE dbo.BasicStudents
SET City = 'Karur'
WHERE StudentID = 101;

COMMIT TRANSACTION;

-- Confirm the committed value.
SELECT *
FROM dbo.BasicStudents
WHERE StudentID = 101;

-- =========================================================
-- 9. DDL: DROP TABLE (CLEANUP)
-- =========================================================

-- These statements permanently remove the sample tables.
-- Run this section only when you have finished practising.
-- Drop the child table first because it references the parent table.

-- DROP TABLE dbo.BasicStudents;
-- DROP TABLE dbo.BasicDepartments;
