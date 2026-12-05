# ISNULL(value, replacement_value)

## What is ISNULL()?

`ISNULL()` is a SQL Server function. It checks whether the first value is NULL.

- If the first value is **not NULL**, it returns that value.
- If the first value **is NULL**, it returns the replacement value.

## Syntax

```sql
ISNULL(value, replacement_value)
```

- `value`: The value we want to check.
- `replacement_value`: The value to return when the first value is NULL.

## Simple Example

Suppose we have this table:

| StudentName | Phone |
|---|---|
| Arun | 9876543210 |
| Bala | NULL |
| Charan | 9123456780 |

We want to display **'Not Provided'** when a phone number is NULL.

```sql
SELECT
    StudentName,
    ISNULL(Phone, 'Not Provided') AS Phone
FROM Students;
```

### Result

| StudentName | Phone |
|---|---|
| Arun | 9876543210 |
| Bala | Not Provided |
| Charan | 9123456780 |

For Bala, Phone is NULL, so ISNULL() returns 'Not Provided'. The original table value is not changed; this replacement is only used in the query result.

## Another Example: Numeric Values

```sql
SELECT ISNULL(NULL, 0) AS Result;
```

**Result:** `0`

Here, NULL is replaced with 0.

## Important Points

- ISNULL() is commonly used in SQL Server.
- It accepts two arguments.
- It returns the first argument when it is not NULL.
- It returns the replacement value when the first argument is NULL.
- In SQL Server, the returned data type is based on the first argument, so choose a compatible replacement value.

**Remember:** ISNULL(value, replacement) means “If value is NULL, use replacement.”
