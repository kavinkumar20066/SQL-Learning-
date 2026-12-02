# SQL Basics — Beginner-Friendly Notes

Welcome! This folder introduces SQL from the beginning. You do not need previous database experience.

## 1. What is data?

**Data** is information. Examples include a student's name, age, mark, or email address.

When an application needs to store and retrieve lots of information, it commonly uses a **database**.

## 2. What is a database?

A **database** is an organized collection of information that can be stored, searched, changed, and managed.

A **Database Management System (DBMS)** is software used to work with databases. Examples include MySQL, Microsoft SQL Server, PostgreSQL, and Oracle Database.

A **relational database** stores related information in tables.

## 3. What is a table?

A table organizes information into rows and columns.

Example: a `Students` table

| StudentID | Name | Age | City |
|---:|---|---:|---|
| 1 | Arun | 20 | Karur |
| 2 | Priya | 21 | Chennai |
| 3 | Ravi | 19 | Coimbatore |

- **Column:** one type of information, such as `Name` or `Age`.
- **Row / record:** one complete entry, such as Arun's details.
- **Cell:** one value at the intersection of a row and a column.
- **Schema:** the structure of a database object, including its columns and data types.

## 4. What is SQL?

**SQL (Structured Query Language)** is a language used to communicate with relational databases.

With SQL, you can:
- Create databases and tables.
- Insert new information.
- Read or retrieve information.
- Update existing information.
- Delete information.
- Control transactions and permissions.

SQL is a language; SQL Server, MySQL, and PostgreSQL are database management systems that understand SQL dialects.

## 5. Common SQL data types

A data type tells the database what kind of value a column can store.

| Data type (SQL Server) | Used for | Example |
|---|---|---|
| `INT` | Whole numbers | `25` |
| `DECIMAL(10,2)` | Exact decimal numbers | `1250.50` |
| `VARCHAR(100)` | Variable-length non-Unicode text | `'Arun'` |
| `NVARCHAR(100)` | Variable-length Unicode text | `N'Priya'` |
| `DATE` | Calendar date | `'2026-12-02'` |
| `BIT` | Boolean-like 0/1 value | `1` |

Choose a data type that matches the information you want to store.

## 6. Keys in a database

Keys help identify rows and connect related tables.

### Primary key
A **primary key** uniquely identifies each row. It cannot contain duplicate values or NULL.

Example: `StudentID` can be the primary key of `Students`.

### Foreign key
A **foreign key** is a column (or group of columns) that references a primary or unique key in another table. It helps maintain relationships between tables.

Example: `Enrollments.StudentID` can reference `Students.StudentID`.

### Candidate key
A **candidate key** is a minimal column (or set of columns) that can uniquely identify a row. One candidate key is selected as the primary key.

### Composite key
A **composite key** uses two or more columns together to identify a row uniquely.

## 7. Constraints

Constraints are rules applied to table columns to help keep data valid.

| Constraint | Meaning |
|---|---|
| `NOT NULL` | A value must be supplied. |
| `UNIQUE` | Values must be unique. |
| `PRIMARY KEY` | Uniquely identifies each row; cannot be NULL. |
| `FOREIGN KEY` | Enforces a relationship with a referenced key. |
| `CHECK` | Requires a value to satisfy a condition. |
| `DEFAULT` | Supplies a value when one is not provided. |

## 8. Main categories of SQL commands

SQL commands are often grouped by what they do. The five categories below are commonly taught as DDL, DML, DQL, DCL, and TCL.

### 8.1 DDL — Data Definition Language

DDL commands define or change the structure of database objects such as tables.

| Command | Purpose |
|---|---|
| `CREATE` | Creates an object, such as a table. |
| `ALTER` | Changes an object's structure. |
| `DROP` | Removes an object. |
| `TRUNCATE` | Removes all rows from a table while keeping its structure. |

Example:

```sql
CREATE TABLE Departments (
    DepartmentID INT PRIMARY KEY,
    DepartmentName VARCHAR(100) NOT NULL
);

ALTER TABLE Departments
ADD Location VARCHAR(100);
```

**Remember:** DDL mainly deals with the structure, not individual row values.

### 8.2 DML — Data Manipulation Language

DML commands add, change, or remove table data.

| Command | Purpose |
|---|---|
| `INSERT` | Adds rows. |
| `UPDATE` | Changes existing rows. |
| `DELETE` | Removes selected rows (or all rows if no filter is used). |

Example:

```sql
INSERT INTO Departments (DepartmentID, DepartmentName)
VALUES (1, 'Computer Science');

UPDATE Departments
SET DepartmentName = 'Computer Engineering'
WHERE DepartmentID = 1;

DELETE FROM Departments
WHERE DepartmentID = 1;
```

**Important:** Always check the `WHERE` condition before running `UPDATE` or `DELETE`. Without it, every row can be affected.

### 8.3 DQL — Data Query Language

DQL is the category commonly used for retrieving data. Its main command is `SELECT`.

Example:

```sql
SELECT DepartmentID, DepartmentName
FROM Departments;

SELECT *
FROM Departments
WHERE DepartmentID = 1;
```

- `SELECT` chooses the columns to display.
- `FROM` identifies the table.
- `WHERE` filters rows based on a condition.
- `ORDER BY` sorts the result.

### 8.4 DCL — Data Control Language

DCL commands manage database permissions.

| Command | Purpose |
|---|---|
| `GRANT` | Gives a permission. |
| `REVOKE` | Removes a previously granted permission. |

Example (requires suitable database permissions):

```sql
GRANT SELECT ON dbo.Departments TO SomeDatabaseUser;
REVOKE SELECT ON dbo.Departments FROM SomeDatabaseUser;
```

The database user must already exist. Permission syntax and behavior can vary between database systems.

### 8.5 TCL — Transaction Control Language

TCL commands manage transactions. A **transaction** is a group of database operations treated as one logical unit.

| Command | Purpose |
|---|---|
| `BEGIN TRANSACTION` | Starts a transaction. |
| `COMMIT` | Saves the transaction's changes. |
| `ROLLBACK` | Cancels uncommitted changes. |
| `SAVE TRANSACTION` | Creates a savepoint in SQL Server. |

Example (SQL Server):

```sql
BEGIN TRANSACTION;

UPDATE Students
SET Age = 21
WHERE StudentID = 1;

-- Save the change:
COMMIT TRANSACTION;

-- Or, instead of COMMIT, cancel the uncommitted change:
-- ROLLBACK TRANSACTION;
```

Do not run both `COMMIT` and `ROLLBACK` for the same completed transaction. Choose the outcome you need.

## 9. DELETE vs TRUNCATE vs DROP

These commands are different:

| Command | What it removes | Keeps the table structure? |
|---|---|---|
| `DELETE` | Selected rows, or all rows without a `WHERE` clause | Yes |
| `TRUNCATE TABLE` | All rows | Yes |
| `DROP TABLE` | The table itself, including its data and definition | No |

In SQL Server, `TRUNCATE TABLE` has restrictions (for example, it cannot be used when the table is referenced by a foreign key). Identity behavior and transaction behavior also differ by command and database system.

## 10. NULL, WHERE, and sorting

- `NULL` means a value is missing or unknown; it is not the same as zero or an empty string.
- Use `IS NULL` or `IS NOT NULL` to test for NULL. Do not use `= NULL`.
- `WHERE` filters rows.
- `ORDER BY` sorts the result. Use `ASC` for ascending and `DESC` for descending order.

Example:

```sql
SELECT *
FROM Students
WHERE City = 'Karur'
ORDER BY Name ASC;

SELECT *
FROM Students
WHERE City IS NULL;
```

## 11. What is a JOIN?

A **JOIN** combines related rows from two or more tables using a matching condition.

Common joins:
- `INNER JOIN`: returns rows with a match in both tables.
- `LEFT JOIN`: returns every row from the left table and matching rows from the right; unmatched right-side columns are NULL.
- `RIGHT JOIN`: returns every row from the right table and matching rows from the left.
- `FULL OUTER JOIN`: returns matched rows and unmatched rows from both sides.

Example:

```sql
SELECT
    s.Name,
    e.CourseName
FROM Students AS s
INNER JOIN Enrollments AS e
    ON s.StudentID = e.StudentID;
```

This example assumes an `Enrollments` table with `StudentID` and `CourseName` columns.

## 12. A simple way to remember the categories

| Category | Think of it as | Main question |
|---|---|---|
| DDL | Structure | How do I create or change a table? |
| DML | Data changes | How do I add, edit, or remove rows? |
| DQL | Data retrieval | How do I read information? |
| DCL | Permissions | Who is allowed to access data? |
| TCL | Transactions | Should I save or cancel these changes? |

## 13. How to practise

1. Read a topic and understand the example.
2. Open a SQL Server query editor or another SQL environment.
3. Run the statements in `01-sql-command-practice.sql` in order.
4. Change the sample values and predict the output before running each query.
5. Practise writing queries without looking at the examples.

**Next topics to learn:** filtering with `WHERE`, operators, aggregate functions (`COUNT`, `SUM`, `AVG`), `GROUP BY`, `HAVING`, joins, subqueries, views, indexes, and normalization.

---

These notes use Microsoft SQL Server syntax for examples. Other database systems have similar concepts but may use different data types, functions, or command behavior.
