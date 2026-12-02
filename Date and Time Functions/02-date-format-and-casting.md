# Date and Time Functions – Part 2: Format and Casting

This lesson explains how to display dates in a particular format and how to convert values between date/time and other data types in **SQL Server (T-SQL)**.

## 1. Formatting vs conversion

These ideas are related, but they are not the same:

- **Formatting** changes how a value is displayed as text.
- **Conversion/casting** changes a value from one data type to another.

For example, a date can be stored as a DATE value and displayed as '02/12/2026'. The display text is not the same thing as the underlying date value.

## 2. FORMAT()

**Purpose:** Converts a date, time, or numeric value into formatted text. FORMAT() returns NVARCHAR.

**Syntax:**

```sql
FORMAT(value, format [, culture])
```

- value: the date/time or number to format.
- format: the .NET format pattern.
- culture: optional culture such as 'en-US' or 'en-GB'.

**Example:**

```sql
DECLARE @MyDate DATE = '2026-12-02';

SELECT
    FORMAT(@MyDate, 'dd-MM-yyyy') AS Format1,
    FORMAT(@MyDate, 'MMMM dd, yyyy') AS Format2,
    FORMAT(@MyDate, 'MMM yyyy') AS Format3;
```

**Expected output (English culture):**

| Format1 | Format2 | Format3 |
|---|---|---|
| 02-12-2026 | December 02, 2026 | Dec 2026 |

**Explanation of patterns:**

| Pattern | Meaning | Example |
|---|---|---|
| dd | Day with two digits | 02 |
| d | Day without a leading zero | 2 |
| MM | Month with two digits | 12 |
| MMM | Short month name | Dec |
| MMMM | Full month name | December |
| yyyy | Four-digit year | 2026 |
| yy | Two-digit year | 26 |
| HH | 24-hour clock hour | 14 |
| hh | 12-hour clock hour | 02 |
| mm | Minute | 35 |
| ss | Second | 20 |
| tt | AM/PM designator | PM |

**Culture example:**

```sql
SELECT
    FORMAT('2026-12-02', 'D', 'en-US') AS USFormat,
    FORMAT('2026-12-02', 'D', 'en-GB') AS GBFormat;
```

The long-date display can differ by culture. FORMAT() uses .NET format patterns and culture rules.

**Important performance note:** FORMAT() is convenient, but it can be slower than simpler conversions when processing large numbers of rows. Avoid using it unnecessarily in large queries or filtering logic.

## 3. CONVERT()

**Purpose:** Converts an expression from one data type to another. It is especially useful in SQL Server when converting dates to text with a chosen style code.

**Syntax:**

```sql
CONVERT(target_data_type, expression [, style])
```

**Example:**

```sql
DECLARE @MyDate DATE = '2026-12-02';

SELECT
    CONVERT(VARCHAR(10), @MyDate, 103) AS BritishFormat,
    CONVERT(VARCHAR(10), @MyDate, 101) AS USFormat,
    CONVERT(VARCHAR(10), @MyDate, 23) AS ISOFormat;
```

**Expected output:**

| BritishFormat | USFormat | ISOFormat |
|---|---|---|
| 02/12/2026 | 12/02/2026 | 2026-12-02 |

**Common date style codes:**

| Style | Display |
|---:|---|
| 101 | mm/dd/yyyy |
| 103 | dd/mm/yyyy |
| 104 | dd.mm.yyyy |
| 105 | dd-mm-yyyy |
| 112 | yyyymmdd |
| 23 | yyyy-mm-dd |
| 120 | yyyy-mm-dd hh:mi:ss (24-hour) |
| 126 | yyyy-mm-ddThh:mi:ss.mmm (ISO 8601 form) |

**Explanation:** CONVERT(VARCHAR(10), @MyDate, 103) converts the date to text using style 103, which displays day/month/year.

## 4. CAST()

**Purpose:** Converts an expression from one data type to another. CAST() uses standard SQL-style syntax and does not have a style argument.

**Syntax:**

```sql
CAST(expression AS target_data_type)
```

**Example 1 – Convert text to DATE:**

```sql
SELECT CAST('2026-12-02' AS DATE) AS ConvertedDate;
```

**Example 2 – Convert DATETIME to DATE:**

```sql
DECLARE @DateTimeValue DATETIME2 = '2026-12-02 14:35:20';

SELECT CAST(@DateTimeValue AS DATE) AS OnlyDate;
```

**Expected output:**

| OnlyDate |
|---|
| 2026-12-02 |

**Explanation:** Casting DATETIME2 to DATE removes the time portion. It does not change the calendar date.

## 5. CAST() vs CONVERT() vs FORMAT()

| Function | Main purpose | Special feature |
|---|---|---|
| CAST() | Convert data types | Standard SQL syntax |
| CONVERT() | Convert data types | SQL Server style codes |
| FORMAT() | Create formatted text | .NET patterns and culture |

Example:

```sql
DECLARE @MyDate DATE = '2026-12-02';

SELECT
    CAST(@MyDate AS VARCHAR(10)) AS CastResult,
    CONVERT(VARCHAR(10), @MyDate, 103) AS ConvertResult,
    FORMAT(@MyDate, 'dd-MM-yyyy') AS FormatResult;
```

For predictable date parsing, prefer unambiguous input formats such as 'yyyy-MM-dd' or an explicitly typed date value. Do not rely on language-dependent strings such as '02/12/2026' without knowing the session's date format.

## 6. Practice questions

1. Use FORMAT() to display '2025-08-15' as '15-08-2025'.
2. Use FORMAT() to display the full month name and year.
3. Use CONVERT() with style 103 to display a date as dd/mm/yyyy.
4. Convert '2024-05-20' into a DATE using CAST().
5. Convert a DATETIME2 value into DATE and observe what happens to the time.
6. Explain the difference between CAST(), CONVERT(), and FORMAT().

## Key takeaway

- FORMAT() is for presentation as text.
- CONVERT() changes data types and supports SQL Server style codes.
- CAST() changes data types using standard SQL syntax.
- Keep dates as date/time types for storage, comparison, sorting, and calculations; format them as text mainly when presenting results.
