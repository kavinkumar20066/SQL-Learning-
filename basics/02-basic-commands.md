# SQL Basic Commands — Simple Explanation with Examples

This guide explains the SQL commands you will use first. The examples use **Microsoft SQL Server (T-SQL)**.

We will use one table called `Employees`.

## 1. CREATE — create a table

**Meaning:** `CREATE` makes a new database object. For example, `CREATE TABLE` creates an empty table with the columns you specify.

**Syntax:**

```sql
CREATE TABLE table_name (
    column1 data_type,
    column2 data_type
);
```

**Example:**

```sql
CREATE TABLE Employees (
    EmployeeID INT,
    EmployeeName VARCHAR(50),
    Age INT,
    City VARCHAR(50)
);
```

**Explanation:**
- `CREATE TABLE` tells SQL to make a table.
- `Employees` is the table name.
- `EmployeeID`, `EmployeeName`, `Age`, and `City` are column names.
- `INT` stores whole numbers.
- `VARCHAR(50)` stores text up to 50 characters.

After running this command, the table exists, but it has no rows yet.

## 2. INSERT — add new rows

**Meaning:** `INSERT` adds new data (rows) into a table.

**Syntax:**

```sql
INSERT INTO table_name (column1, column2)
VALUES (value1, value2);
```

**Example — insert one employee:**

```sql
INSERT INTO Employees (EmployeeID, EmployeeName, Age, City)
VALUES (1, 'Arun', 22, 'Karur');
```

**Example — insert multiple employees:**

```sql
INSERT INTO Employees (EmployeeID, EmployeeName, Age, City)
VALUES
    (2, 'Priya', 23, 'Chennai'),
    (3, 'Ravi', 21, 'Coimbatore');
```

**Explanation:**
- `INSERT INTO Employees` selects the table where you want to add data.
- The column list tells SQL the order of the values.
- `VALUES` provides the actual data.
- Text values are written inside single quotes.
- Each set of parentheses represents one new row.

## 3. SELECT — read or display data

**Meaning:** `SELECT` retrieves data from a table. It does not change the stored rows.

**Example — display every column:**

```sql
SELECT *
FROM Employees;
```

The `*` means all columns.

**Example — display only selected columns:**

```sql
SELECT EmployeeName, City
FROM Employees;
```

This displays only the employee name and city.

**Example — display rows that match a condition:**

```sql
SELECT *
FROM Employees
WHERE Age > 21;
```

`WHERE` filters the rows. Only employees whose age is greater than 21 are returned.

## 4. UPDATE — change existing data

**Meaning:** `UPDATE` changes values in existing rows.

**Syntax:**

```sql
UPDATE table_name
SET column_name = new_value
WHERE condition;
```

**Example:**

```sql
UPDATE Employees
SET City = 'Salem'
WHERE EmployeeID = 1;
```

**Explanation:**
- `UPDATE Employees` says which table to change.
- `SET City = 'Salem'` gives the new city value.
- `WHERE EmployeeID = 1` selects the row to change.

**Important:** If you leave out `WHERE`, SQL Server updates that column in every row. Check your condition before running an UPDATE.

## 5. DELETE — remove selected rows

**Meaning:** `DELETE` removes rows from a table. The table itself remains.

**Syntax:**

```sql
DELETE FROM table_name
WHERE condition;
```

**Example:**

```sql
DELETE FROM Employees
WHERE EmployeeID = 3;
```

This removes the employee whose ID is 3.

**Important:** If you leave out `WHERE`, all rows are deleted. The table structure remains.

## 6. ALTER TABLE — change the table structure

**Meaning:** `ALTER TABLE` changes the structure of an existing table.

**Example — add a column:**

```sql
ALTER TABLE Employees
ADD Email VARCHAR(100);
```

**Explanation:**
- `ALTER TABLE Employees` selects the table to change.
- `ADD Email VARCHAR(100)` adds a new column named `Email`.
- Existing rows will have NULL in this new column unless a value/default is supplied.

## 7. TRUNCATE TABLE — remove all rows

**Meaning:** `TRUNCATE TABLE` removes every row from a table, but keeps the table and its columns.

**Example:**

```sql
TRUNCATE TABLE Employees;
```

**Explanation:**
- All employee rows are removed.
- The `Employees` table still exists.
- You can insert new rows into it afterward.
- There is no `WHERE` clause with `TRUNCATE TABLE`.

In SQL Server, TRUNCATE has restrictions, including foreign-key references, and resets an identity counter when one exists. It can be rolled back when used inside a transaction.

## 8. DROP TABLE — remove the table itself

**Meaning:** `DROP TABLE` removes the table definition and its data.

**Example:**

```sql
DROP TABLE Employees;
```

After this command, the `Employees` table no longer exists. You must create it again before using it.

Be careful: this is not the same as deleting rows.

## 9. CREATE DATABASE — create a database

**Meaning:** `CREATE DATABASE` creates a new database.

**Example:**

```sql
CREATE DATABASE CompanyDB;
```

After creating it, select it before creating tables:

```sql
USE CompanyDB;
```

You need permission to create a database. Do not run this example if a database with that name already exists.

## 10. Quick comparison

| Command | Simple meaning | What happens? |
|---|---|---|
| `CREATE` | Make | Creates a table or database. |
| `INSERT` | Add | Adds new rows. |
| `SELECT` | Read | Displays matching data. |
| `UPDATE` | Change | Modifies existing row values. |
| `DELETE` | Remove rows | Removes selected rows; table stays. |
| `ALTER` | Change structure | Adds or changes table columns/structure. |
| `TRUNCATE` | Empty table | Removes all rows; table stays. |
| `DROP` | Remove object | Removes the table itself. |

## 11. DELETE vs TRUNCATE vs DROP — remember this

Imagine the table is a notebook:

- **DELETE:** erase one or more entries from the notebook.
- **TRUNCATE:** erase all entries, but keep the empty notebook.
- **DROP:** throw away the notebook itself.

## 12. Best order to practise

1. Run `CREATE TABLE` to make the table.
2. Run `INSERT` to add three employees.
3. Run `SELECT` to see the rows.
4. Run `UPDATE` to change one employee's city.
5. Run `DELETE` to remove one employee.
6. Run `ALTER TABLE` to add an email column.
7. Run `TRUNCATE TABLE` only after you understand that it empties the whole table.
8. Run `DROP TABLE` only when you want to remove the table completely.

For a guided script, open **02-basic-commands-practice.sql** in this folder. It contains the same commands in a safe practice order, with the destructive examples at the end.
