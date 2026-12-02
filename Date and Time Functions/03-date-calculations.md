# Date and Time Functions – Part 3: Calculations

This lesson explains how to add or subtract date/time intervals and how to calculate the difference between two dates in **SQL Server (T-SQL)**.

## 1. What are date calculations?

Date calculations help answer questions such as:

- What is the date 10 days after an order?
- What date was 3 months before today?
- How many days has an employee worked?
- How many months are between two dates?
- What is the last day of a month?

The main functions in this lesson are DATEADD(), DATEDIFF(), DATETRUNC(), and EOMONTH().

## 2. DATEADD()

**Purpose:** Adds a specified number of date/time units to a date. A negative number subtracts units.

**Syntax:**

```sql
DATEADD(datepart, number, date)
```

- datepart: the unit to add, such as DAY, MONTH, or YEAR.
- number: how many units to add (negative values subtract).
- date: the starting date/time value.

**Example 1 – Add days:**

```sql
SELECT DATEADD(DAY, 10, '2026-12-02') AS NewDate;
```

**Output:**

| NewDate |
|---|
| 2026-12-12 |

**Example 2 – Subtract months:**

```sql
SELECT DATEADD(MONTH, -3, '2026-12-02') AS PreviousDate;
```

**Output:**

| PreviousDate |
|---|
| 2026-09-02 |

**Example 3 – Add years:**

```sql
SELECT DATEADD(YEAR, 2, '2026-12-02') AS FutureDate;
```

**Output:**

| FutureDate |
|---|
| 2028-12-02 |

**Important month-end behaviour:** If the target month does not contain the original day number, DATEADD(MONTH, ...) returns the last valid day of the target month.

```sql
SELECT DATEADD(MONTH, 1, '2026-01-31') AS Result;
```

Result: 2026-02-28.

## 3. DATEDIFF()

**Purpose:** Returns the number of datepart boundaries crossed between two date/time values.

**Syntax:**

```sql
DATEDIFF(datepart, startdate, enddate)
```

**Example 1 – Difference in days:**

```sql
SELECT DATEDIFF(DAY, '2026-12-02', '2026-12-12') AS DaysDifference;
```

**Output:**

| DaysDifference |
|---:|
| 10 |

**Example 2 – Difference in months:**

```sql
SELECT DATEDIFF(MONTH, '2026-01-15', '2026-04-10') AS MonthDifference;
```

**Output:**

| MonthDifference |
|---:|
| 3 |

**Why is the result 3?** DATEDIFF(MONTH, ...) counts month boundaries crossed: January to February, February to March, and March to April. It does not mean that three complete months have elapsed.

**Example 3 – Difference in years:**

```sql
SELECT DATEDIFF(YEAR, '2020-12-31', '2021-01-01') AS YearDifference;
```

Result: 1, because a year boundary was crossed, even though only one day separates the dates.

**Common date parts:** YEAR, QUARTER, MONTH, DAY, WEEK, HOUR, MINUTE, SECOND, and MILLISECOND.

**Important:** DATEDIFF() returns an INT and can overflow for very large differences at small units such as milliseconds. SQL Server also provides DATEDIFF_BIG() for larger ranges.

## 4. DATETRUNC()

**Purpose:** Truncates a date/time value to the beginning of a specified date part. Smaller parts are set to their starting values.

**Availability:** DATETRUNC() is available in SQL Server 2022 and later.

**Syntax:**

```sql
DATETRUNC(datepart, date)
```

**Example:**

```sql
DECLARE @MyDate DATETIME2 = '2026-12-02 14:35:20.1234567';

SELECT
    DATETRUNC(YEAR, @MyDate) AS StartOfYear,
    DATETRUNC(MONTH, @MyDate) AS StartOfMonth,
    DATETRUNC(DAY, @MyDate) AS StartOfDay,
    DATETRUNC(HOUR, @MyDate) AS StartOfHour;
```

**Expected output:**

| StartOfYear | StartOfMonth | StartOfDay | StartOfHour |
|---|---|---|---|
| 2026-01-01 00:00:00.0000000 | 2026-12-01 00:00:00.0000000 | 2026-12-02 00:00:00.0000000 | 2026-12-02 14:00:00.0000000 |

**Explanation:** DATETRUNC(MONTH, ...) keeps the year and month, but moves the date to the first day of that month and resets the time to midnight.

Common date parts include YEAR, QUARTER, MONTH, WEEK, DAY, HOUR, MINUTE, and SECOND. WEEK truncation follows SQL Server's week-start rules, which are affected by SET DATEFIRST.

## 5. EOMONTH()

**Purpose:** Returns the last day of the month for a given date. You can optionally move forward or backward by a number of months first.

**Syntax:**

```sql
EOMONTH(start_date [, month_to_add])
```

**Example 1 – Last day of the current month:**

```sql
SELECT EOMONTH('2026-12-02') AS MonthEnd;
```

**Output:**

| MonthEnd |
|---|
| 2026-12-31 |

**Example 2 – Last day of the next month:**

```sql
SELECT EOMONTH('2026-12-02', 1) AS NextMonthEnd;
```

**Output:** 2027-01-31.

**Example 3 – Last day of the previous month:**

```sql
SELECT EOMONTH('2026-12-02', -1) AS PreviousMonthEnd;
```

**Output:** 2026-11-30.

**Explanation:** The second argument shifts the starting date by the specified number of months, then EOMONTH() returns that month's final date.

## 6. DATETRUNC() vs EOMONTH()

| Function | Returns |
|---|---|
| DATETRUNC(MONTH, date) | First day of the month at midnight |
| EOMONTH(date) | Last calendar day of the month |

For '2026-12-02':

- DATETRUNC(MONTH, ...) → 2026-12-01 00:00:00
- EOMONTH(...) → 2026-12-31

## 7. Practical examples with an Orders table

**Orders due 7 days after the order date:**

```sql
SELECT
    OrderID,
    OrderDate,
    DATEADD(DAY, 7, OrderDate) AS DueDate
FROM Orders;
```

**Number of day boundaries between order date and today:**

```sql
SELECT
    OrderID,
    OrderDate,
    DATEDIFF(DAY, OrderDate, GETDATE()) AS DaysSinceOrder
FROM Orders;
```

**Start of the month for each order (SQL Server 2022+):**

```sql
SELECT
    OrderID,
    OrderDate,
    DATETRUNC(MONTH, OrderDate) AS MonthStart
FROM Orders;
```

**Last day of the order month:**

```sql
SELECT
    OrderID,
    OrderDate,
    EOMONTH(OrderDate) AS MonthEnd
FROM Orders;
```

## 8. Practice questions

1. Add 15 days to '2025-08-15'.
2. Subtract 2 months from '2026-06-20'.
3. Find the number of day boundaries between '2026-01-01' and '2026-01-31'.
4. Explain why DATEDIFF(MONTH, '2026-01-31', '2026-02-01') returns 1.
5. Find the first day of December 2026 using DATETRUNC().
6. Find the last day of February 2024 using EOMONTH().
7. Display each order's due date as 30 days after OrderDate.

## Key takeaway

- DATEADD() moves a date forward or backward.
- DATEDIFF() counts datepart boundaries crossed, not necessarily complete elapsed units.
- DATETRUNC() returns the beginning of a selected date part (SQL Server 2022+).
- EOMONTH() returns the last calendar day of a month.
