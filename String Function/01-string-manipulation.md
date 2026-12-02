# SQL String Functions – String Manipulation

This lesson explains four SQL Server functions used to join text, change letter case, and remove unwanted spaces.

## 1. What is a string?

A **string** is text stored in a database.

Examples:
- 'Kavin'
- 'Hello World'
- 'SQL Server'

String functions help us work with this text.

## 2. CONCAT() – Join strings

### Meaning
`CONCAT()` joins two or more strings into one string.

### Syntax
```sql
SELECT CONCAT(string1, string2, ...);
```

### Example
```sql
SELECT CONCAT('Kavin', ' Kumar') AS FullName;
```

**Output**

| FullName |
|---|
| Kavin Kumar |

### Example with table columns
Suppose an `Employees` table contains `FirstName` and `LastName`.

```sql
SELECT
    CONCAT(FirstName, ' ', LastName) AS FullName
FROM Employees;
```

- `FirstName` supplies the first name.
- `' '` adds one space between the names.
- `LastName` supplies the last name.
- `AS FullName` gives the result column a readable name.

**Important:** In SQL Server, `CONCAT()` treats a `NULL` argument as an empty string.

## 3. UPPER() – Convert text to uppercase

### Meaning
`UPPER()` changes all alphabetic characters in a string to capital letters.

### Syntax
```sql
SELECT UPPER(column_name)
FROM table_name;
```

### Example
```sql
SELECT UPPER('kavin kumar') AS UpperName;
```

**Output**

| UpperName |
|---|
| KAVIN KUMAR |

### Table example
```sql
SELECT UPPER(FirstName) AS CapitalName
FROM Employees;
```

The stored value is not changed. This query only displays the result in uppercase.

## 4. LOWER() – Convert text to lowercase

### Meaning
`LOWER()` changes all alphabetic characters in a string to small letters.

### Syntax
```sql
SELECT LOWER(column_name)
FROM table_name;
```

### Example
```sql
SELECT LOWER('SQL SERVER') AS LowerText;
```

**Output**

| LowerText |
|---|
| sql server |

### Table example
```sql
SELECT LOWER(FirstName) AS SmallName
FROM Employees;
```

The original data remains unchanged.

## 5. TRIM() – Remove spaces from both ends

### Meaning
`TRIM()` removes spaces from the beginning and end of a string. It does not remove spaces between words.

### Syntax
```sql
SELECT TRIM(string);
```

### Example
```sql
SELECT TRIM('   Hello SQL   ') AS CleanText;
```

**Output**

| CleanText |
|---|
| Hello SQL |

The spaces before `Hello` and after `SQL` are removed. The space between the words remains.

### Why is TRIM() useful?
Sometimes a user enters a name with extra spaces, such as `'  Kavin  '`. Removing those outside spaces can help keep text consistent.

```sql
SELECT TRIM(FirstName) AS CleanName
FROM Employees;
```

**SQL Server note:** `TRIM()` is available in SQL Server 2017 and later. In older versions, use `LTRIM(RTRIM(string))` to remove spaces from both ends.

## 6. Quick comparison

| Function | Purpose | Example | Result |
|---|---|---|---|
| CONCAT() | Joins text | CONCAT('SQL', ' Server') | SQL Server |
| UPPER() | Makes text uppercase | UPPER('hello') | HELLO |
| LOWER() | Makes text lowercase | LOWER('HELLO') | hello |
| TRIM() | Removes outside spaces | TRIM('  Hi  ') | Hi |

## 7. Practice questions

Try these queries yourself:

1. Join the first name 'Kavin' and last name 'Kumar' with a space using `CONCAT()`.
2. Display 'database' in uppercase.
3. Display 'WELCOME' in lowercase.
4. Remove the extra spaces from '   Learn SQL   ' using `TRIM()`.
5. Use `CONCAT()` to display each employee's first and last name from an `Employees` table.

## 8. Remember

- `CONCAT()` joins strings.
- `UPPER()` converts text to uppercase.
- `LOWER()` converts text to lowercase.
- `TRIM()` removes spaces from the beginning and end.
- These functions return a result; they do not permanently update the stored column values.
