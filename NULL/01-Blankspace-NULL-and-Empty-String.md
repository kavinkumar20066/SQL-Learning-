# Blank Space, NULL, and Empty String in SQL

These three things may look similar, but SQL treats them differently.

## 1. NULL

**NULL means that a value is missing, unknown, or not available.**

Example: A student has not provided a phone number. We do not know the phone number, so the database stores `NULL`.

```sql
INSERT INTO Students (Name, Phone)
VALUES ('Arun', NULL);
```

NULL is not zero, not an empty string, and not a space. It means there is no known value.

## 2. Empty String

An empty string is written as `''` (two single quotes with nothing between them).

It means the value is text, but the text contains zero characters.

```sql
INSERT INTO Students (Name, City)
VALUES ('Bala', '');
```

The City value is present as an empty piece of text. It is not NULL.

## 3. Blank Space

A blank space is a space character inside a string. For example, `' '` contains one space.

```sql
INSERT INTO Students (Name, City)
VALUES ('Charan', ' ');
```

The City value contains a character, but that character is a space. It is not an empty string and it is not NULL.

## Quick Comparison

| Value | Meaning | Example |
|---|---|---|
| NULL | No known / available value | `NULL` |
| Empty string | Text with zero characters | `''` |
| Blank space | Text containing a space | `' '` |

## Why is NULL important?

- It tells us that information is missing or not known.
- It helps us identify incomplete records.
- It prevents us from treating missing information as if it were a real value such as 0 or an empty string.
- We must handle it carefully in calculations, conditions, and reports.

## Important: How SQL handles NULL

A normal comparison such as `Phone = NULL` does not correctly find NULL values. Use `IS NULL` instead.

```sql
SELECT *
FROM Students
WHERE Phone IS NULL;
```

To find rows that have a value:

```sql
SELECT *
FROM Students
WHERE Phone IS NOT NULL;
```

**Remember:** NULL means missing/unknown, `''` means empty text, and `' '` means text containing a space.
