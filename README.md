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

**Khumo Nakedi**  
**Michael Szigethy**

GitHub: [@nakediKhumo03](https://github.com/nakediKhumo03)  
GitHub: [@Miz-Bl](https://github.com/Miz-Bl)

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

![Database Design 1](Assets/Chapter8_DatabaseDesign1.png)

![Database Design 2](Assets/Chapter8_DatabaseDesign2.png)

![Database Design 3](Assets/Chapter8_DatabaseDesign3.png)

---

## Chapter 9 - Functions

## Query 1A

Generate a new lowercase user ID for every customer by combining the first two letters of their first name, an underscore, the first five letters of their last name, and their customer ID.

![Query 1A](Assets/Chapter9_Query1A.png)

## Query 1B

Generate a new company email address for every customer using the previous query as an inline view and adding the @sakila.org domain to each user ID.

![Query 1B](Assets/Chapter9_Query1B.png)

## Query 2

Display rental information using QUARTER(), WEEK(), and TIME_FORMAT() to extract and format rental dates and times. Sort the results by rental date.

![Query 2](Assets/Chapter9_Query2.png)

## Query 3A

Retrieve outstanding rentals by joining the rental, inventory, and film tables. Calculate the rental due date using DATE_ADD() and determine the day of the week using DAYOFWEEK().

![Query 3A](Assets/Chapter9_Query3A.png)

## Query 3B

Use the previous query as an inline view and apply a CASE statement to calculate new rental due dates based on weekend closures.

- Saturday: Add two days.
- Sunday: Add one day.
- Otherwise: Keep the original due date.

Filter the results to display weekend due dates and sort by rental ID.

![Query 3B](Assets/Chapter9_Query3B.png)
