# SQL String Functions – String Extraction

String extraction means taking only a selected part of a larger string.

This lesson explains three SQL Server functions:
- `LEFT()` – takes characters from the beginning.
- `RIGHT()` – takes characters from the end.
- `SUBSTRING()` – takes characters from a position you specify.

## 1. LEFT() – Extract characters from the beginning

### Meaning
`LEFT()` returns a specified number of characters from the left side (beginning) of a string.

### Syntax
```sql
SELECT LEFT(string, number_of_characters);
```

### Example
```sql
SELECT LEFT('DATABASE', 4) AS ExtractedText;
```

**Output**

| ExtractedText |
|---|
| DATA |

Explanation:
- The string is `DATABASE`.
- We requested 4 characters.
- Starting from the left, the first four characters are D, A, T, A.

### Table example
```sql
SELECT
    FirstName,
    LEFT(FirstName, 3) AS FirstThreeLetters
FROM Employees;
```

This returns the first three characters of every employee's first name.

## 2. RIGHT() – Extract characters from the end

### Meaning
`RIGHT()` returns a specified number of characters from the right side (end) of a string.

### Syntax
```sql
SELECT RIGHT(string, number_of_characters);
```

### Example
```sql
SELECT RIGHT('DATABASE', 4) AS ExtractedText;
```

**Output**

| ExtractedText |
|---|
| BASE |

Explanation:
- The string is `DATABASE`.
- We requested 4 characters.
- Starting from the right, the last four characters are B, A, S, E.

### Table example
```sql
SELECT
    FirstName,
    RIGHT(FirstName, 3) AS LastThreeLetters
FROM Employees;
```

This returns the last three characters of every employee's first name.

## 3. SUBSTRING() – Extract characters from a chosen position

### Meaning
`SUBSTRING()` extracts characters from a string by using a starting position and the number of characters to return.

### Syntax
```sql
SELECT SUBSTRING(string, start_position, number_of_characters);
```

- `string`: the original text.
- `start_position`: where extraction begins.
- `number_of_characters`: how many characters to return.

**Important:** In SQL Server, string positions start at **1**, not 0.

### Example
```sql
SELECT SUBSTRING('DATABASE', 2, 3) AS ExtractedText;
```

**Output**

| ExtractedText |
|---|
| ATA |

Explanation:

| Position | 1 | 2 | 3 | 4 | 5 | 6 | 7 | 8 |
|---|---|---|---|---|---|---|---|---|
| Character | D | A | T | A | B | A | S | E |

- Start at position 2: A.
- Take 3 characters: A, T, A.
- Result: `ATA`.

### Another example
```sql
SELECT SUBSTRING('SQL SERVER', 5, 6) AS ExtractedText;
```

**Output:** `SERVER`

The extraction starts at position 5 (S) and returns 6 characters.

### Table example
```sql
SELECT
    FirstName,
    SUBSTRING(FirstName, 2, 3) AS ExtractedPart
FROM Employees;
```

This starts at the second character of each first name and returns three characters.

## 4. Quick comparison

| Function | Starting point | What you specify |
|---|---|---|
| LEFT() | Beginning of the string | Number of characters |
| RIGHT() | End of the string | Number of characters |
| SUBSTRING() | A position you choose | Starting position and number of characters |

## 5. Practice questions

Use the string `'PROGRAMMING'` for questions 1–3:

1. Extract the first 4 characters using `LEFT()`.
2. Extract the last 4 characters using `RIGHT()`.
3. Extract 3 characters starting from position 4 using `SUBSTRING()`.
4. Display the first two letters of every employee's first name.
5. Display the last two letters of every employee's first name.
6. Extract three characters from each employee's first name, starting at position 2.

## 6. Remember

- `LEFT(text, n)` takes n characters from the beginning.
- `RIGHT(text, n)` takes n characters from the end.
- `SUBSTRING(text, start, length)` takes characters from a position you choose.
- SQL Server string positions start at 1.
