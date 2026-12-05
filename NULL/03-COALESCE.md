# COALESCE(value1, value2, value3, ...)

## What is COALESCE()?

`COALESCE()` returns the **first value that is not NULL** from the list of values.

It checks the values from left to right.

## Syntax

```sql
COALESCE(value1, value2, value3, ...)
```

You can provide two or more expressions.

## Simple Example

```sql
SELECT COALESCE(NULL, NULL, 'Hello', 'Welcome') AS Result;
```

**Result:** `Hello`

How does it work?

1. First value is NULL, so move to the next.
2. Second value is NULL, so move to the next.
3. Third value is 'Hello', which is not NULL.
4. Return 'Hello'. The remaining values are not checked.

## Example with a Student Table

Suppose a student may have a personal email or a college email.

| StudentName | PersonalEmail | CollegeEmail |
|---|---|---|
| Arun | NULL | arun@college.com |
| Bala | bala@gmail.com | bala@college.com |
| Charan | NULL | NULL |

We want to display the personal email when available. Otherwise, display the college email.

```sql
SELECT
    StudentName,
    COALESCE(PersonalEmail, CollegeEmail, 'Email Not Available') AS ContactEmail
FROM Students;
```

### Result

| StudentName | ContactEmail |
|---|---|
| Arun | arun@college.com |
| Bala | bala@gmail.com |
| Charan | Email Not Available |

For Arun, the personal email is NULL, so COALESCE() returns the college email. For Charan, both email values are NULL, so it returns the final fallback text.

## Important Points

- COALESCE() can accept multiple arguments.
- It returns the first non-NULL value.
- If every argument is NULL, it returns NULL.
- It is part of standard SQL and is supported by SQL Server and many other database systems.
- The expressions must have compatible types; SQL Server determines the result type using data-type precedence.

**Remember:** COALESCE() means “Check from left to right and return the first value that is not NULL.”
