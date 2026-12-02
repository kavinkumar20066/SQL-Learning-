# Date and Time Functions – Part 1: Extraction

This lesson explains how to extract a particular part of a date or time value in **SQL Server (T-SQL)**.

## 1. What does extraction mean?

A date value can contain several parts:

- Year: 2026
- Month: 12
- Day: 2
- Hour, minute, and second: 14:35:20

Extraction means retrieving only the part you need without changing the original date.

We will use this example:

```sql
DECLARE @MyDate DATETIME2 = '2026-12-02 14:35:20';
```

## 2. DAY()

**Purpose:** Returns the day of the month as an integer from 1 to 31.

**Syntax:**

```sql
DAY(date)
```

**Example:**

```sql
SELECT DAY('2026-12-02') AS DayNumber;
```

**Output:**

| DayNumber |
|---:|
| 2 |

**Explanation:** The date is December 2, 2026. DAY() returns only the day number, which is 2.

## 3. MONTH()

**Purpose:** Returns the month number from 1 to 12.

**Syntax:**

```sql
MONTH(date)
```

**Example:**

```sql
SELECT MONTH('2026-12-02') AS MonthNumber;
```

**Output:**

| MonthNumber |
|---:|
| 12 |

**Explanation:** December is the twelfth month, so MONTH() returns 12.

## 4. YEAR()

**Purpose:** Returns the year as an integer.

**Syntax:**

```sql
YEAR(date)
```

**Example:**

```sql
SELECT YEAR('2026-12-02') AS YearNumber;
```

**Output:**

| YearNumber |
|---:|
| 2026 |

**Explanation:** YEAR() extracts only the year part.

## 5. DATEPART()

**Purpose:** Returns a selected date or time part as an integer. Unlike DAY(), MONTH(), and YEAR(), you choose which part to extract.

**Syntax:**

```sql
DATEPART(datepart, date)
```

Common date parts:

| Date part | Meaning |
|---|---|
| YEAR or YY | Year |
| QUARTER or QQ | Quarter (1–4) |
| MONTH or MM | Month (1–12) |
| DAY or DD | Day of month |
| WEEK or WK | Week number |
| WEEKDAY or DW | Weekday number (depends on DATEFIRST setting) |
| HOUR or HH | Hour |
| MINUTE or MI | Minute |
| SECOND or SS | Second |
| MILLISECOND or MS | Millisecond |

**Examples:**

```sql
DECLARE @MyDate DATETIME2 = '2026-12-02 14:35:20';

SELECT
    DATEPART(YEAR, @MyDate) AS YearNumber,
    DATEPART(QUARTER, @MyDate) AS QuarterNumber,
    DATEPART(MONTH, @MyDate) AS MonthNumber,
    DATEPART(DAY, @MyDate) AS DayNumber,
    DATEPART(HOUR, @MyDate) AS HourNumber,
    DATEPART(MINUTE, @MyDate) AS MinuteNumber,
    DATEPART(SECOND, @MyDate) AS SecondNumber;
```

**Expected output:**

| YearNumber | QuarterNumber | MonthNumber | DayNumber | HourNumber | MinuteNumber | SecondNumber |
|---:|---:|---:|---:|---:|---:|---:|
| 2026 | 4 | 12 | 2 | 14 | 35 | 20 |

**Explanation:** DATEPART() extracts the part named in its first argument. December belongs to quarter 4.

**Important:** WEEKDAY results depend on the session's SET DATEFIRST setting. Do not assume a particular weekday number without checking that setting.

## 6. DATENAME()

**Purpose:** Returns the name of a specified date part as text (nvarchar), rather than returning its number.

**Syntax:**

```sql
DATENAME(datepart, date)
```

**Example:**

```sql
DECLARE @MyDate DATE = '2026-12-02';

SELECT
    DATENAME(MONTH, @MyDate) AS MonthName,
    DATENAME(WEEKDAY, @MyDate) AS WeekdayName;
```

**Expected output in an English-language session:**

| MonthName | WeekdayName |
|---|---|
| December | Wednesday |

**Explanation:** MONTH() returns 12, while DATENAME(MONTH, ...) returns the text December. The language setting can affect the names returned by DATENAME().

## 7. DAY() vs DATEPART() vs DATENAME()

| Function | Example | Result type | Example result |
|---|---|---|---|
| DAY(date) | DAY('2026-12-02') | Integer | 2 |
| MONTH(date) | MONTH('2026-12-02') | Integer | 12 |
| YEAR(date) | YEAR('2026-12-02') | Integer | 2026 |
| DATEPART(MONTH, date) | DATEPART(MONTH, '2026-12-02') | Integer | 12 |
| DATENAME(MONTH, date) | DATENAME(MONTH, '2026-12-02') | Text | December |

## 8. Practical table example

Imagine an Orders table with an OrderDate column. To find the year and month for every order:

```sql
SELECT
    OrderID,
    OrderDate,
    YEAR(OrderDate) AS OrderYear,
    MONTH(OrderDate) AS OrderMonth,
    DATENAME(MONTH, OrderDate) AS OrderMonthName
FROM Orders;
```

## 9. Practice questions

1. Extract the day from '2025-08-15'.
2. Extract the month number from '2024-03-21'.
3. Display the year of each order in the Orders table.
4. Use DATEPART() to extract the hour from '2026-12-02 09:45:30'.
5. Use DATENAME() to display the month name for each order.

## Key takeaway

- DAY(), MONTH(), and YEAR() are quick ways to extract common date parts.
- DATEPART() returns a chosen date/time part as a number.
- DATENAME() returns the selected part as text.
