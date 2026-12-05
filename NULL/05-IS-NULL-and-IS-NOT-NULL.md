# IS NULL and IS NOT NULL

## What are IS NULL and IS NOT NULL?

These are SQL conditions used to check whether a column contains NULL.

- `IS NULL`: Finds rows where the value is NULL.
- `IS NOT NULL`: Finds rows where the value is not NULL.

## 1. IS NULL

Use `IS NULL` when you want to find missing or unknown values.

### Example

Suppose the Students table contains:

| StudentName | Phone |
|---|---|
| Arun | 9876543210 |
| Bala | NULL |
| Charan | 9123456780 |
| Deepa | NULL |

Find students whose phone number is missing:

```sql
SELECT *
FROM Students
WHERE Phone IS NULL;
```

### Result

| StudentName | Phone |
|---|---|
| Bala | NULL |
| Deepa | NULL |

Only rows with a NULL phone value are returned.

## 2. IS NOT NULL

Use `IS NOT NULL` when you want to find rows that have a value.

### Example

Find students whose phone number is available:

```sql
SELECT *
FROM Students
WHERE Phone IS NOT NULL;
```

### Result

| StudentName | Phone |
|---|---|
| Arun | 9876543210 |
| Charan | 9123456780 |

Only rows where Phone is not NULL are returned.

## Important: Do not use = NULL

This is not the correct way to check for NULL:

```sql
-- Incorrect
SELECT *
FROM Students
WHERE Phone = NULL;
```

Use this instead:

```sql
-- Correct
SELECT *
FROM Students
WHERE Phone IS NULL;
```

SQL uses three-valued logic: a comparison with NULL usually evaluates to UNKNOWN, not TRUE or FALSE. That is why we use IS NULL and IS NOT NULL.

## Quick Comparison

| Condition | Meaning |
|---|---|
| `IS NULL` | The value is missing / NULL |
| `IS NOT NULL` | The value is not NULL |

**Remember:** Use IS NULL to find missing values and IS NOT NULL to find available values.
