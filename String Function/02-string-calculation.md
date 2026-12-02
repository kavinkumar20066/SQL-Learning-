# SQL String Functions – String Calculation

This lesson explains `LEN()`, a SQL Server function that calculates the number of characters in a string.

## 1. LEN() – Count characters

### Meaning
`LEN()` returns the number of characters in a string.

It counts letters, numbers, and spaces between words.

### Syntax
```sql
SELECT LEN(string);
```

### Example 1 – Count a word
```sql
SELECT LEN('Kavin') AS TotalLength;
```

**Output**

| TotalLength |
|---:|
| 5 |

Explanation:
- K = 1
- a = 2
- v = 3
- i = 4
- n = 5

So, the result is 5.

### Example 2 – Count a sentence
```sql
SELECT LEN('Hello SQL') AS TotalLength;
```

**Output**

| TotalLength |
|---:|
| 9 |

There are 5 characters in `Hello`, 1 space, and 3 characters in `SQL`. Total = 9.

### Example 3 – Use LEN() with a table
Suppose the `Employees` table contains a `FirstName` column.

```sql
SELECT
    FirstName,
    LEN(FirstName) AS NameLength
FROM Employees;
```

This displays each employee's name and the number of characters in that name.

## 2. Important SQL Server behaviour

**LEN() does not count trailing spaces** at the end of a string.

```sql
SELECT LEN('SQL   ') AS TotalLength;
```

The result is **3**, because the spaces at the end are ignored.

However, spaces between words are counted:

```sql
SELECT LEN('SQL Server') AS TotalLength;
```

The result is **10**: 3 letters + 1 space + 6 letters.

If you need to count trailing spaces too, SQL Server's `DATALENGTH()` can help for a known data type and encoding. It returns bytes, not always characters, so it is not a direct replacement for `LEN()`.

## 3. Practice questions

1. Find the length of 'Database'.
2. Find the length of 'SQL Server'.
3. Find the length of 'Artificial Intelligence'.
4. Display each employee's first name and its length.
5. Compare the results of `LEN('Hello   ')` and `LEN('Hello World')`.

## 4. Remember

- `LEN()` calculates the number of characters.
- Spaces between words are counted.
- Trailing spaces at the end are not counted by SQL Server's `LEN()`.
- `LEN()` returns a number.
