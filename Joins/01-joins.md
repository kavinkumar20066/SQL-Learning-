# SQL Joins – Complete Beginner Guide

## 1. What is a JOIN?

A **JOIN** combines rows from two or more tables using a related column.

For example, imagine we have two tables:

### Employees

| EmployeeID | EmployeeName | DepartmentID |
|---:|---|---:|
| 1 | Arun | 10 |
| 2 | Banu | 20 |
| 3 | Charan | 30 |
| 4 | Divya | NULL |

### Departments

| DepartmentID | DepartmentName |
|---:|---|
| 10 | IT |
| 20 | HR |
| 40 | Finance |

The common column is `DepartmentID`. We can use it to connect employees with their departments.

> The examples in this lesson use SQL Server (T-SQL). The main JOIN syntax is also common to many SQL databases.

## 2. INNER JOIN – Only matching rows

### Meaning
An `INNER JOIN` returns only the rows that have a match in both tables.

Think of it as: **show employees only when their DepartmentID exists in Departments.**

### Syntax
```sql
SELECT columns
FROM TableA
INNER JOIN TableB
    ON TableA.CommonColumn = TableB.CommonColumn;
```

### Example
```sql
SELECT
    E.EmployeeName,
    D.DepartmentName
FROM Employees AS E
INNER JOIN Departments AS D
    ON E.DepartmentID = D.DepartmentID;
```

**Result**

| EmployeeName | DepartmentName |
|---|---|
| Arun | IT |
| Banu | HR |

Why are Charan and Divya missing?
- Charan has DepartmentID 30, which does not exist in Departments.
- Divya has NULL for DepartmentID, so there is no matching department.

## 3. LEFT JOIN / LEFT OUTER JOIN

### Meaning
A `LEFT JOIN` returns:
1. Every row from the left table.
2. Matching rows from the right table.
3. If there is no match, right-table columns contain `NULL`.

The table written after `FROM` is the left table. The table written after `LEFT JOIN` is the right table.

### Syntax
```sql
SELECT columns
FROM TableA
LEFT JOIN TableB
    ON TableA.CommonColumn = TableB.CommonColumn;
```

### Example
```sql
SELECT
    E.EmployeeName,
    D.DepartmentName
FROM Employees AS E
LEFT JOIN Departments AS D
    ON E.DepartmentID = D.DepartmentID;
```

**Result**

| EmployeeName | DepartmentName |
|---|---|
| Arun | IT |
| Banu | HR |
| Charan | NULL |
| Divya | NULL |

All employees appear, even when they do not have a matching department.

**Remember:** `LEFT JOIN` and `LEFT OUTER JOIN` mean the same thing.

## 4. RIGHT JOIN / RIGHT OUTER JOIN

### Meaning
A `RIGHT JOIN` returns:
1. Every row from the right table.
2. Matching rows from the left table.
3. If there is no match, left-table columns contain `NULL`.

### Example
```sql
SELECT
    E.EmployeeName,
    D.DepartmentName
FROM Employees AS E
RIGHT JOIN Departments AS D
    ON E.DepartmentID = D.DepartmentID;
```

**Result**

| EmployeeName | DepartmentName |
|---|---|
| Arun | IT |
| Banu | HR |
| NULL | Finance |

Finance appears even though no employee belongs to it.

**Remember:** `RIGHT JOIN` and `RIGHT OUTER JOIN` mean the same thing.

## 5. FULL OUTER JOIN

### Meaning
A `FULL OUTER JOIN` returns:
- All matching rows.
- Unmatched rows from the left table.
- Unmatched rows from the right table.

Where a row has no match, the columns from the other table show `NULL`.

### Example
```sql
SELECT
    E.EmployeeName,
    D.DepartmentName
FROM Employees AS E
FULL OUTER JOIN Departments AS D
    ON E.DepartmentID = D.DepartmentID;
```

**Result**

| EmployeeName | DepartmentName |
|---|---|
| Arun | IT |
| Banu | HR |
| Charan | NULL |
| Divya | NULL |
| NULL | Finance |

**Remember:** `FULL JOIN` and `FULL OUTER JOIN` mean the same thing.

## 6. CROSS JOIN

### Meaning
A `CROSS JOIN` combines every row from the first table with every row from the second table.

It does not need an `ON` condition.

If the first table has 4 rows and the second table has 3 rows:

`4 × 3 = 12` result rows.

### Syntax
```sql
SELECT columns
FROM TableA
CROSS JOIN TableB;
```

### Example
```sql
SELECT
    E.EmployeeName,
    D.DepartmentName
FROM Employees AS E
CROSS JOIN Departments AS D;
```

There are 4 employees and 3 departments, so the result contains 12 combinations.

**Use case:** Creating every possible combination, such as products and available sizes.

## 7. SELF JOIN

### Meaning
A `SELF JOIN` joins a table to itself. It is useful when rows in one table are related to other rows in the same table.

Example: an employee table may store each employee's manager ID.

### Example table

| EmployeeID | EmployeeName | ManagerID |
|---:|---|---:|
| 1 | Meena | NULL |
| 2 | Arun | 1 |
| 3 | Banu | 1 |

### Query
```sql
SELECT
    E.EmployeeName AS Employee,
    M.EmployeeName AS Manager
FROM Employees AS E
LEFT JOIN Employees AS M
    ON E.ManagerID = M.EmployeeID;
```

We use two aliases:
- `E` represents the employee row.
- `M` represents the manager row from the same table.

## 8. JOIN types at a glance

| JOIN | What it returns |
|---|---|
| INNER JOIN | Matching rows from both tables |
| LEFT JOIN | All left rows + matching right rows |
| RIGHT JOIN | All right rows + matching left rows |
| FULL OUTER JOIN | All rows from both sides |
| CROSS JOIN | Every possible row combination |
| SELF JOIN | A table joined to itself |

## 9. Visual diagrams – Understand each JOIN

The diagrams below show which rows are returned by each JOIN.

- **Circle A (blue):** the left table, written after `FROM`.
- **Circle B (orange):** the right table, written after `JOIN`.
- **Green area:** the rows included in the result.
- **Overlapping area:** rows that have matching values in the join columns.

![Visual diagrams for INNER, LEFT, RIGHT, FULL OUTER, CROSS, and SELF JOIN](join-diagrams.svg)

### How to understand each diagram

**1. INNER JOIN**

Only the green overlapping area is returned. A row must have a match in both tables.

**2. LEFT JOIN**

The entire left circle (A) is green. Every row from the left table is returned. Matching data from the right table is added; unmatched right-side columns become `NULL`.

**3. RIGHT JOIN**

The entire right circle (B) is green. Every row from the right table is returned. Matching data from the left table is added; unmatched left-side columns become `NULL`.

**4. FULL OUTER JOIN**

Both circles are green. Every row from both tables is returned. Where there is no match, the other table's columns become `NULL`.

**5. CROSS JOIN**

A Venn diagram is not suitable for CROSS JOIN because it does not look for matching rows. The diagram shows every row from A connected to every row from B. If A has 3 rows and B has 2 rows, the result has `3 × 2 = 6` combinations.

**6. SELF JOIN**

A SELF JOIN connects a table to itself. The diagram shows the same Employees table used twice with different aliases: `E` for an employee and `M` for that employee's manager.

**Important:** These are visual guides to row inclusion, not pie charts or percentage measurements. The number of rows returned by a JOIN depends on the actual table data and matching condition.

## 10. Practice questions

Use the Employees and Departments examples above.

1. Display only employees who have a matching department using `INNER JOIN`.
2. Display every employee and their department, including employees without a match, using `LEFT JOIN`.
3. Display every department, including departments with no employees, using `RIGHT JOIN`.
4. Display all employees and all departments, including unmatched rows, using `FULL OUTER JOIN`.
5. Create every employee-and-department combination using `CROSS JOIN`.
6. Explain why `LEFT JOIN` can return `NULL` for department columns.

## 11. Important points to remember

- A JOIN combines rows from tables.
- The `ON` clause describes how rows match for INNER, LEFT, RIGHT, and FULL joins.
- LEFT and RIGHT depend on the order of tables in the query.
- OUTER is optional in `LEFT OUTER JOIN`, `RIGHT OUTER JOIN`, and `FULL OUTER JOIN`.
- CROSS JOIN creates combinations and does not use an `ON` condition.
- SELF JOIN uses the same table with different aliases.
- Anti joins are covered separately in `02-anti-joins.md`.
