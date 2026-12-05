# NULLIF(value1, value2)

## What is NULLIF()?

`NULLIF()` compares two values.

- If both values are equal, it returns **NULL**.
- If the values are different, it returns the **first value**.

## Syntax

```sql
NULLIF(value1, value2)
```

## Simple Example 1: Values Are Equal

```sql
SELECT NULLIF(10, 10) AS Result;
```

**Result:** `NULL`

Why? Both values are 10, so NULLIF() returns NULL.

## Simple Example 2: Values Are Different

```sql
SELECT NULLIF(10, 5) AS Result;
```

**Result:** `10`

Why? The values are different, so NULLIF() returns the first value (10).

## Practical Example: Avoid Division by Zero

Suppose we calculate the average score per attempt. Some rows may have zero attempts.

```sql
SELECT TotalScore / NULLIF(Attempts, 0) AS AverageScore
FROM ExamResults;
```

How does it help?

- If Attempts is 0, `NULLIF(Attempts, 0)` returns NULL.
- The query avoids dividing by zero; the result of that division is NULL.
- If Attempts is not 0, NULLIF() returns the Attempts value, and the division can be performed.

## Important Points

- NULLIF() accepts exactly two expressions.
- Equal values produce NULL.
- Different values produce the first expression.
- It is useful when you need to turn a particular value, such as 0, into NULL.

**Remember:** NULLIF(value1, value2) means “If both values are equal, return NULL; otherwise, return value1.”
