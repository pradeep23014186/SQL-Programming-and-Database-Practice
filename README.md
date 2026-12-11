# SQL Programming and Database Practice

This repository contains hands-on SQL practice arranged into Simple, Medium, and Hard levels.
The topics match the database skills listed in my resume: SQL, MySQL, SQLite, and PL/SQL fundamentals.

## Database
The scripts use **MySQL 8.0+** syntax. Run `01_Schema_and_Sample_Data/01_create_database_and_tables.sql`
first, then run the query files in order.

## Practice areas
- Database and table creation, keys, constraints, and sample data
- SELECT, filtering, sorting, INSERT, UPDATE, and DELETE
- Aggregate functions, GROUP BY, HAVING, and joins
- Subqueries, CASE expressions, views, CTEs, and window functions
- Practice data inspired by common application databases, including users, projects,
  document processing, and code review records

## Folder structure
```text
SQL-Programming-and-Database-Practice/
├── 01_Schema_and_Sample_Data/
│   └── 01_create_database_and_tables.sql
├── 02_Simple_SQL/
│   └── 01_to_15_simple_queries.sql
├── 03_Medium_SQL/
│   └── 16_to_30_medium_queries.sql
├── 04_Hard_SQL/
│   └── 31_to_45_hard_queries.sql
├── README.md
└── .gitignore
```

## How to run
1. Install or open MySQL 8.0+ (or use an online MySQL environment).
2. Run the schema and sample-data script first.
3. Run the Simple, Medium, and Hard query files.
4. Read each question above its query and try writing your own solution before checking it.

## Important note
These are learning and practice exercises. The sample application tables are designed for SQL
practice and are not claimed to be the actual database schema of any resume project.
