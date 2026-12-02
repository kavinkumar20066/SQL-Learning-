# SQL Anti Joins – Beginner Guide

## 1. What is an Anti Join?

An **ANTI JOIN** returns rows from one table that do **not** have a matching row in another table.

Simple meaning:

- A normal INNER JOIN finds matching rows.
- An ANTI JOIN finds rows without a match.

For example, imagine:
- An Employees table contains employees and their DepartmentID.
- A Departments table contains valid department IDs.

We may want to find employees who do not belong to any department listed in the Departments table.

> Important for SQL Server: there is no direct `ANTI JOIN` keyword. We write anti-join logic using `NOT EXISTS`, or using an outer join followed by an `IS NULL` check. These are common SQL patterns.

## 2. Sample tables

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

The matching department IDs are 10 and 20.

- Charan has DepartmentID 30, which is not present in Departments.
- Divya has a NULL DepartmentID and therefore has no matching department.

## 3. LEFT ANTI JOIN – Rows in the left table with no match

### Meaning
A left anti join returns rows from the left table that do not have a matching row in the right table.

In our example, it returns employees without a matching department.

### Method 1 – NOT EXISTS (recommended)

```sql
SELECT
    E.EmployeeID,
    E.EmployeeName,
    E.DepartmentID
FROM Employees AS E
WHERE NOT EXISTS
(
    SELECT 1
    FROM Departments AS D
    WHERE D.DepartmentID = E.DepartmentID
);
```

**Result**

| EmployeeID | EmployeeName | DepartmentID |
|---:|---|---:|
| 3 | Charan | 30 |
| 4 | Divya | NULL |

### Understand it step by step

1. SQL reads an employee row from Employees.
2. The subquery checks whether a matching DepartmentID exists in Departments.
3. `NOT EXISTS` keeps the employee only when the subquery finds no matching row.
4. The final result contains Charan and Divya.

**Why use SELECT 1?** The subquery only needs to check whether a matching row exists. The selected value is not used in the result.

### Method 2 – LEFT JOIN with IS NULL

```sql
SELECT
    E.EmployeeID,
    E.EmployeeName,
    E.DepartmentID
FROM Employees AS E
LEFT JOIN Departments AS D
    ON E.DepartmentID = D.DepartmentID
WHERE D.DepartmentID IS NULL;
```

Explanation:
- `LEFT JOIN` keeps every employee.
- Matching departments are filled in when found.
- When there is no match, the right-side `D.DepartmentID` is NULL.
- `WHERE D.DepartmentID IS NULL` keeps only unmatched employees.

Both methods express a left anti join for this example.

## 4. RIGHT ANTI JOIN – Rows in the right table with no match

### Meaning
A right anti join returns rows from the right table that do not have a matching row in the left table.

In our example, it finds departments that have no employees.

### Method 1 – NOT EXISTS

```sql
SELECT
    D.DepartmentID,
    D.DepartmentName
FROM Departments AS D
WHERE NOT EXISTS
(
    SELECT 1
    FROM Employees AS E
    WHERE E.DepartmentID = D.DepartmentID
);
```

**Result**

| DepartmentID | DepartmentName |
|---:|---|
| 40 | Finance |

Finance is returned because no employee has DepartmentID 40.

### Method 2 – RIGHT JOIN with IS NULL

```sql
SELECT
    D.DepartmentID,
    D.DepartmentName
FROM Employees AS E
RIGHT JOIN Departments AS D
    ON E.DepartmentID = D.DepartmentID
WHERE E.EmployeeID IS NULL;
```

This keeps departments from the right side and then selects only those without a matching employee.

You can also write the same logic with Departments on the left and use `LEFT JOIN`.

## 5. NOT IN – Another way to express an anti-match

Example: find employees whose DepartmentID is not in the list of department IDs.

```sql
SELECT
    EmployeeID,
    EmployeeName,
    DepartmentID
FROM Employees
WHERE DepartmentID NOT IN
(
    SELECT DepartmentID
    FROM Departments
);
```

**Important NULL warning:** `NOT IN` can produce unexpected results if the subquery returns even one NULL value. SQL uses three-valued logic (TRUE, FALSE, UNKNOWN). For this reason, `NOT EXISTS` is usually the safer and clearer anti-join choice.

Also, the query above does not return employees whose own DepartmentID is NULL. If you want those rows too, add an explicit condition:

```sql
SELECT
    E.EmployeeID,
    E.EmployeeName,
    E.DepartmentID
FROM Employees AS E
WHERE E.DepartmentID IS NULL
   OR NOT EXISTS
   (
       SELECT 1
       FROM Departments AS D
       WHERE D.DepartmentID = E.DepartmentID
   );
```

This includes both NULL department IDs and IDs that have no match.

## 6. Common anti-join patterns

| Pattern | What it finds |
|---|---|
| Left anti join | Rows in the left table with no right-table match |
| Right anti join | Rows in the right table with no left-table match |
| `NOT EXISTS` | Rows for which a matching row does not exist |
| `LEFT JOIN ... WHERE right_key IS NULL` | Left-side rows without a right-side match |
| `NOT IN` | Values not in a subquery/list; handle NULL carefully |

These are descriptions and query patterns, not separate SQL Server JOIN keywords. SQL Server does not provide a direct `LEFT ANTI JOIN` or `RIGHT ANTI JOIN` syntax.

## 7. INNER JOIN vs ANTI JOIN

| INNER JOIN | ANTI JOIN |
|---|---|
| Finds matching rows | Finds rows without a match |
| Example: employees with valid departments | Example: employees with no matching department |
| Uses a JOIN condition | Commonly uses NOT EXISTS or LEFT JOIN + IS NULL |

## 8. Practice questions

1. Find employees whose DepartmentID does not exist in Departments using `NOT EXISTS`.
2. Find departments that do not have any employees.
3. Write the left anti join using `LEFT JOIN` and `IS NULL`.
4. Rewrite the left anti join using `NOT EXISTS`.
5. Explain why `NOT IN` can be risky when the subquery returns NULL.
6. Find employees whose DepartmentID is NULL or does not match a department.

## 9. Remember

- Anti joins find rows without a match.
- A left anti join returns unmatched rows from the left table.
- A right anti join returns unmatched rows from the right table.
- SQL Server has no direct ANTI JOIN keyword.
- `NOT EXISTS` is usually the clearest and safest anti-join pattern.
- Use a non-nullable right-side key in the `IS NULL` test when using the outer-join method.
