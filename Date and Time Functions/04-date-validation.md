# Date and Time Functions – Part 4: Validation

This lesson explains how to check whether a value can be interpreted as a valid date/time in **SQL Server (T-SQL)**.

## 1. What is date validation?

Date validation means checking whether input data represents a valid date or time before using it.

For example:

- '2026-12-02' is a valid calendar date.
- '2026-02-30' is not a valid calendar date.
- 'Hello' is not a date value.

Validation is useful when importing data from Excel, CSV files, forms, or external systems.

## 2. ISDATE()

**Purpose:** Checks whether an expression is a valid date/time value that SQL Server can convert to a DATETIME value.

**Syntax:**

```sql
ISDATE(expression)
```

**Return values:**

- 1 = SQL Server considers the expression a valid date/time value.
- 0 = SQL Server does not consider it a valid date/time value.

**Example 1 – Valid date:**

```sql
SELECT ISDATE('2026-12-02') AS IsValidDate;
```

Expected result: 1.

**Example 2 – Invalid date:**

```sql
SELECT ISDATE('2026-02-30') AS IsValidDate;
```

Expected result: 0.

**Example 3 – Non-date text:**

```sql
SELECT ISDATE('Hello') AS IsValidDate;
```

Expected result: 0.

## 3. Important limitation of ISDATE()

ISDATE() does not simply check whether a value can be converted to every SQL Server date/time type. It checks validity according to SQL Server's DATETIME conversion rules and can be affected by language and DATEFORMAT settings.

For example, strings such as '03/04/2026' can be interpreted differently depending on date settings.

Also, ISDATE() returns 0 for DATETIME2 values with more than three fractional-second digits.

For reliable validation of a particular target type, prefer TRY_CONVERT() or TRY_CAST().

## 4. Safer validation with TRY_CONVERT()

TRY_CONVERT() attempts a conversion:

- If conversion succeeds, it returns the converted value.
- If conversion fails, it returns NULL instead of raising a conversion error for ordinary conversion failures.

**Syntax:**

```sql
TRY_CONVERT(target_data_type, expression [, style])
```

**Example:**

```sql
SELECT
    TRY_CONVERT(DATE, '2026-12-02', 23) AS ValidDate,
    TRY_CONVERT(DATE, '2026-02-30', 23) AS InvalidDate;
```

Expected result:

| ValidDate | InvalidDate |
|---|---|
| 2026-12-02 | NULL |

Style 23 expects the yyyy-mm-dd form.

## 5. TRY_CAST()

TRY_CAST() works similarly to TRY_CONVERT(), but it uses CAST-style syntax and does not accept a style argument.

**Syntax:**

```sql
TRY_CAST(expression AS target_data_type)
```

**Example:**

```sql
SELECT
    TRY_CAST('2026-12-02' AS DATE) AS ValidDate,
    TRY_CAST('not a date' AS DATE) AS InvalidDate;
```

Expected result:

| ValidDate | InvalidDate |
|---|---|
| 2026-12-02 | NULL |

## 6. Practical validation with imported data

Imagine a staging table containing dates stored as text:

```sql
CREATE TABLE DateImport
(
    ImportID INT,
    DateText VARCHAR(30)
);

INSERT INTO DateImport (ImportID, DateText)
VALUES
    (1, '2026-12-02'),
    (2, '2026-02-30'),
    (3, 'not a date'),
    (4, '2025-08-15');
```

**Find rows that contain valid dates:**

```sql
SELECT
    ImportID,
    DateText,
    TRY_CONVERT(DATE, DateText, 23) AS ConvertedDate
FROM DateImport
WHERE TRY_CONVERT(DATE, DateText, 23) IS NOT NULL;
```

**Find rows that contain invalid dates:**

```sql
SELECT
    ImportID,
    DateText
FROM DateImport
WHERE TRY_CONVERT(DATE, DateText, 23) IS NULL;
```

**Explanation:** TRY_CONVERT() returns a DATE for valid input and NULL for invalid input. Checking for NULL lets us separate valid rows from rows that need correction.

## 7. ISDATE() vs TRY_CONVERT() vs TRY_CAST()

| Function | What it does | Failure result |
|---|---|---|
| ISDATE() | Checks validity using DATETIME rules | 0 |
| TRY_CONVERT() | Attempts conversion to a chosen type; can use a style | NULL |
| TRY_CAST() | Attempts conversion using CAST syntax | NULL |

**Recommendation:** For new SQL Server code, use TRY_CONVERT() or TRY_CAST() when you need to validate and convert data to a specific target type such as DATE or DATETIME2. Use ISDATE() when you specifically need its DATETIME-based check.

## 8. Practice questions

1. Use ISDATE() to check '2025-08-15'.
2. Use ISDATE() to check '2025-02-30'.
3. Use TRY_CAST() to convert '2024-05-20' into DATE.
4. Use TRY_CONVERT() with style 23 to validate '2026-12-02'.
5. Create a query that returns only invalid date strings from the DateImport table.
6. Explain why TRY_CONVERT() is generally safer than relying on ISDATE() before converting a value to DATE.

## Key takeaway

- ISDATE() returns 1 or 0, but follows DATETIME rules and can depend on date settings.
- TRY_CONVERT() and TRY_CAST() return the converted value or NULL when conversion fails.
- Validate imported text before using it in date calculations.
