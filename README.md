# MySQL_Chapter8_9

## Table of Contents

- [Summary](#summary)
- [Collaborator](#collaborator)
- [New Concepts Used](#new-concepts-used)
- [Chapter 8 - Database Design](#chapter-8---database-design)
- [Chapter 9 - Functions](#chapter-9---functions)
- [Query 1A](#query-1a)
- [Query 1B](#query-1b)
- [Query 2](#query-2)
- [Query 3A](#query-3a)
- [Query 3B](#query-3b)

---

## Summary

This project covers Chapters 8 and 9 of MySQL, focusing on working with data types, database design, and SQL functions.

Chapter 8 focuses on designing a relational database based on a retail transaction receipt. The assignment demonstrates how to select appropriate data types, establish primary keys, apply constraints, assign default values, and maintain data integrity without storing unnecessary calculated values.

Chapter 9 uses the Sakila database to demonstrate how SQL functions can manipulate strings, generate customer user IDs and email addresses, format rental information, calculate due dates, and adjust rental deadlines based on weekend closures.

Screenshots of database designs, MySQL Workbench queries, and results are included to document each exercise.

## Collaborator

**Faith C**
**Khumo Nakedi**  


GitHub: [@nakediKhumo03](https://github.com/nakediKhumo03)  
GitHub: [@Miz-Bl](https://github.com/fafal80/Chapter8_and_9/blob/main/README.md)

## New Concepts Used

### Chapter 8 - Data Types

- TINYINT
- SMALLINT
- MEDIUMINT
- INT
- DECIMAL
- VARCHAR
- DATE
- DATETIME
- TIMESTAMP
- PRIMARY KEY
- AUTO_INCREMENT
- NOT NULL
- UNIQUE
- UNSIGNED
- DEFAULT
- CURRENT_DATE
- CURRENT_TIMESTAMP
- Audit fields
- Relational database design
- Table and column naming conventions

### Chapter 9 - Functions

- CONCAT()
- LOWER()
- LEFT()
- QUARTER()
- WEEK()
- TIME_FORMAT()
- DATE_ADD()
- DAYOFWEEK()
- CASE statements
- WHEN, THEN, and ELSE
- INTERVAL
- Nested functions
- Subqueries in the FROM clause
- Inline views (derived tables)
- Wildcard character (*)
- IS NULL
- IN operator
- INNER JOIN
- ORDER BY

---

## Chapter 8 - Database Design

Designing a relational database based on a retail transaction receipt using appropriate data types, primary keys, constraints, and default values.

The database design includes the following tables:

- Country
- Store
- Employee
- Category
- Gender
- Color
- Size
- Item
- Customer
- Transaction
- Transaction Item

---


## Chapter 9 - Functions

## Query 1A

Generate a new lowercase user ID for every customer using CONCAT(), LEFT(), and LOWER().

![Query 1A](Assets/Query1a-Chp9-img.png)

## Query 1B

Generate a new company email address for every customer using an inline view and the @sakila.org domain.

![Query 1B](Assets/Query1b-Chp9-img.png)

## Query 2

Display rental information using QUARTER(), WEEK(), and TIME_FORMAT(), sorted by rental date.

![Query 2](Assets/Query2-Chp9-img.png)

## Query 3A

Retrieve outstanding rentals and calculate their due dates and corresponding days of the week using DATE_ADD() and DAYOFWEEK().

![Query 3A](Assets/Query3a-Chp9-img.png)

## Query 3B

Use an inline view and a CASE statement to adjust rental due dates that fall on a Saturday or Sunday.

![Query 3B](Assets/Query3b-Chp9-img.png)
