# SQL Set Operators

This lesson explains the four main SQL Server set operators:

1. UNION
2. UNION ALL
3. INTERSECT
4. EXCEPT

> **Correction:** The set operator is called `INTERSECT`, not `INSERT`. INSERT is a separate SQL command used to add rows into a table.

## 1. What are Set Operators?

Set operators combine the results of two or more SELECT queries into one result.

For example, imagine two tables:

**Students2025**

| StudentID | StudentName |
|---:|---|
| 1 | Arun |
| 2 | Bala |
| 3 | Kavin |

**Students2026**

| StudentID | StudentName |
|---:|---|
| 2 | Bala |
| 3 | Kavin |
| 4 | Priya |

We can use set operators to combine or compare the rows returned by SELECT statements.

## 2. Rules of Set Operators

When using set operators, follow these important rules:

### Rule 1: Same number of columns

Both SELECT statements must return the same number of columns.

**Correct:**

```sql
SELECT StudentID, StudentName
FROM Students2025
UNION
SELECT StudentID, StudentName
FROM Students2026;
```

Both queries return two columns.

**Incorrect:**

```sql
SELECT StudentID, StudentName
FROM Students2025
UNION
SELECT StudentID
FROM Students2026;
```

The first query returns two columns, but the second returns only one. SQL Server raises an error.

### Rule 2: Corresponding columns must have compatible data types

The first column in the first SELECT is matched with the first column in the second SELECT. The second column is matched with the second column, and so on.

The data types should be the same or compatible so SQL Server can convert them to a common type.

**Example:**

```sql
SELECT StudentID
FROM Students2025
UNION
SELECT StudentName
FROM Students2026;
```

This is not a suitable match if StudentID is INT and StudentName is VARCHAR. SQL Server may try implicit conversion and produce an error.

### Rule 3: Column order is important

The columns are matched by their position, not by their names.

**Correct:**

```sql
SELECT StudentID, StudentName
FROM Students2025
UNION
SELECT StudentID, StudentName
FROM Students2026;
```

**Wrong column order:**

```sql
SELECT StudentID, StudentName
FROM Students2025
UNION
SELECT StudentName, StudentID
FROM Students2026;
```

The first column of one query is matched with the first column of the other query. Keep corresponding columns in the same order.

### Rule 4: ORDER BY is used at the end

When combining SELECT results with a set operator, place the final ORDER BY after the last SELECT query.

**Correct:**

```sql
SELECT StudentID, StudentName
FROM Students2025
UNION
SELECT StudentID, StudentName
FROM Students2026
ORDER BY StudentID;
```

**Incorrect:**

```sql
SELECT StudentID, StudentName
FROM Students2025
ORDER BY StudentID
UNION
SELECT StudentID, StudentName
FROM Students2026;
```

For a simple combined query, ORDER BY sorts the final combined result, not each individual SELECT result.

### Rule 5: The SELECT statements must return the same number of columns in the same logical order

Use matching columns that represent the same kind of information. Column names in the final result are normally taken from the first SELECT statement.

## 3. UNION

**Purpose:** Combines the results of two SELECT statements and removes duplicate rows.

**Syntax:**

```sql
SELECT column1, column2
FROM table1
UNION
SELECT column1, column2
FROM table2;
```

**Example:**

```sql
SELECT StudentID, StudentName
FROM Students2025
UNION
SELECT StudentID, StudentName
FROM Students2026;
```

**Output:**

| StudentID | StudentName |
|---:|---|
| 1 | Arun |
| 2 | Bala |
| 3 | Kavin |
| 4 | Priya |

**Explanation:**

- The first SELECT returns Arun, Bala, and Kavin.
- The second SELECT returns Bala, Kavin, and Priya.
- UNION combines both results.
- Duplicate complete rows are removed.
- Bala and Kavin appear only once because their rows are identical in both results.

**Remember:** UNION removes duplicate rows based on all selected columns together.

## 4. UNION ALL

**Purpose:** Combines the results of two SELECT statements and keeps duplicate rows.

**Syntax:**

```sql
SELECT column1, column2
FROM table1
UNION ALL
SELECT column1, column2
FROM table2;
```

**Example:**

```sql
SELECT StudentID, StudentName
FROM Students2025
UNION ALL
SELECT StudentID, StudentName
FROM Students2026;
```

**Output:**

| StudentID | StudentName |
|---:|---|
| 1 | Arun |
| 2 | Bala |
| 3 | Kavin |
| 2 | Bala |
| 3 | Kavin |
| 4 | Priya |

**Explanation:**

- UNION ALL combines both query results.
- It does not remove duplicates.
- Bala and Kavin appear twice because they are present in both tables.

**Remember:** UNION ALL is generally faster than UNION when duplicate removal is not required, because it does not need to perform that extra duplicate-elimination step.

## 5. INTERSECT

**Purpose:** Returns only the distinct rows that appear in both SELECT query results.

**Syntax:**

```sql
SELECT column1, column2
FROM table1
INTERSECT
SELECT column1, column2
FROM table2;
```

**Example:**

```sql
SELECT StudentID, StudentName
FROM Students2025
INTERSECT
SELECT StudentID, StudentName
FROM Students2026;
```

**Output:**

| StudentID | StudentName |
|---:|---|
| 2 | Bala |
| 3 | Kavin |

**Explanation:**

- The first query returns Arun, Bala, and Kavin.
- The second query returns Bala, Kavin, and Priya.
- INTERSECT returns only the rows common to both results.
- Arun and Priya are excluded because they do not appear in both.

**Remember:** INTERSECT means common rows between the query results.

## 6. EXCEPT

**Purpose:** Returns distinct rows from the first SELECT result that do not appear in the second SELECT result.

**Syntax:**

```sql
SELECT column1, column2
FROM table1
EXCEPT
SELECT column1, column2
FROM table2;
```

**Example:**

```sql
SELECT StudentID, StudentName
FROM Students2025
EXCEPT
SELECT StudentID, StudentName
FROM Students2026;
```

**Output:**

| StudentID | StudentName |
|---:|---|
| 1 | Arun |

**Explanation:**

- The first query returns Arun, Bala, and Kavin.
- The second query returns Bala, Kavin, and Priya.
- EXCEPT returns rows from the first result that are missing from the second result.
- Arun is returned because he appears only in Students2025.

**Remember:** EXCEPT compares in the direction you write it. Reversing the two SELECT statements can produce a different result.

## 7. Difference between all Set Operators

Using Students2025 and Students2026 from the beginning of this lesson:

| Operator | Result | Removes duplicates? |
|---|---|---|
| UNION | All rows from both results | Yes |
| UNION ALL | All rows from both results | No |
| INTERSECT | Rows common to both results | Yes |
| EXCEPT | Rows in the first result but not the second | Yes |

## 8. Visual way to remember

Think of the two query results as two groups:

- **UNION:** Everything from both groups.
- **UNION ALL:** Everything from both groups, including repeated rows.
- **INTERSECT:** Only the common rows.
- **EXCEPT:** Only rows from the first group that are not in the second group.

## 9. Complete practice setup

Run this setup in SQL Server before trying the practice questions:

```sql
CREATE TABLE Students2025
(
    StudentID INT,
    StudentName VARCHAR(50)
);

CREATE TABLE Students2026
(
    StudentID INT,
    StudentName VARCHAR(50)
);

INSERT INTO Students2025 (StudentID, StudentName)
VALUES
    (1, 'Arun'),
    (2, 'Bala'),
    (3, 'Kavin');

INSERT INTO Students2026 (StudentID, StudentName)
VALUES
    (2, 'Bala'),
    (3, 'Kavin'),
    (4, 'Priya');
```

Now execute each set operator query from this lesson and compare your output with the expected results.

## 10. Practice questions

1. Write a query to combine the two student tables and remove duplicate rows.
2. Write a query to combine the two tables while keeping duplicates.
3. Find students who are present in both tables.
4. Find students who are in Students2025 but not in Students2026.
5. Find students who are in Students2026 but not in Students2025.
6. Explain the difference between UNION and UNION ALL.
7. What happens if the two SELECT statements return different numbers of columns?
8. Why is column order important when using set operators?
9. Where should ORDER BY be placed in a combined query?

## 11. Important interview points

- UNION combines result sets and removes duplicate rows.
- UNION ALL combines result sets and keeps duplicate rows.
- INTERSECT returns common rows.
- EXCEPT returns rows from the first result that are absent from the second.
- Each SELECT must return the same number of columns.
- Corresponding columns must have compatible data types and be in the correct order.
- For a combined query, put the final ORDER BY at the end.
- Set operators compare complete rows across the selected columns.

## Key takeaway

Set operators work on the results of SELECT statements. Use UNION to combine unique rows, UNION ALL to keep all rows, INTERSECT to find common rows, and EXCEPT to find rows that exist in the first result but not the second.
