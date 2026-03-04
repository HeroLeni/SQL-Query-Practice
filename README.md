📊 SQL Query Practice — Users Table

A progressive set of SQL queries organized by difficulty level, designed to practice fundamental to advanced MySQL/PostgreSQL concepts using a users table.
🗂️ Table of Contents

    Overview

    Table Structure

    Compatibility

    Levels

    How to Use

Overview

This project contains 25+ SQL queries grouped into 5 difficulty levels, ranging from basic SELECT statements to window functions and subqueries. It's ideal for practicing analytical thinking with relational data.
Table Structure

The queries assume a users table with (at minimum) the following columns:

| Column                | Type    | Description           |
| --------------------- | ------- | --------------------- |
| first_name, last_name | VARCHAR | User's full name      |
| email                 | VARCHAR | Contact email         |
| role                  | VARCHAR | e.g. admin, employee  |
| document_type         | VARCHAR | e.g. CC, TI           |
| birth_date            | DATE    | Used to calculate age |
| income                | DECIMAL | Monthly income        |
| company               | VARCHAR | Employer (nullable)   |
| status                | VARCHAR | e.g. active, inactive |
| marital_status        | VARCHAR | e.g. married, single  |
| children_count        | INT     | Number of children    |
| is_verified           | TINYINT | Boolean flag          |
| profession            | VARCHAR | User's profession     |
| city                  | VARCHAR | City of residence     |

⚙️ Compatibility

| Engine     | Min Version | Notes                                                                       |
| ---------- | ----------- | --------------------------------------------------------------------------- |
| MySQL      | 8.0+        | Full support, including window functions                                    |
| PostgreSQL | 10+         | Compatible; replace TIMESTAMPDIFF() with DATE_PART('year', AGE(birth_date)) |

    ⚠️ Note: PostgreSQL does not support TIMESTAMPDIFF(). Use DATE_PART('year', AGE(birth_date)) as a replacement for all age-related queries.

Levels
Level 1 — Fundamentals

Basic filtering and selection: SELECT, WHERE, LIKE, IS NULL, and calculated columns with TIMESTAMPDIFF.
Level 2 — Combined Conditions

Multi-condition filtering using AND, BETWEEN, IS NOT NULL, and age-based logic.
Level 3 — Aggregations

Grouping and summarizing data with GROUP BY, COUNT, and AVG.
Level 4 — Analytical Thinking

Advanced aggregations using HAVING, ORDER BY, LIMIT, and CASE WHEN for conditional counting.
Level 5 — Engineer Level

Production-grade queries featuring:

    CASE WHEN age classification

    RANK() OVER(PARTITION BY ...) window functions

    Subqueries with WHERE income > (SELECT AVG(...))

How to Use

    Import or create your users table in your database.

    Populate it with sample data (or use a seed script).

    Run queries from each level in order to build understanding progressively.

sql
-- Example: Run a Level 5 window function query
SELECT first_name, city, income,
    RANK() OVER(PARTITION BY city ORDER BY income DESC) AS income_rank
FROM users;

Compatible with MySQL 8.0+ and PostgreSQL 10+ (required for window functions in Level 5).

Created By:
Juan Eduardo Zorrilla Chavez 
Github: HeroLeni
Telegram: KaenNoYami
