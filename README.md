# sql-postgresql-practice
SQL Practice with PostgreSQL

A collection of SQL queries I write while practising with PostgreSQL.

Folder structure
sql-postgresql-practice/
├── README.md
└── window-functions/
    └── row_number.sql
Topics
Window functions: numbering, ranking, running totals and comparing rows
How to run
Install PostgreSQL.
Create a practice database:
bash
createdb sql_practice
Run a query file against tables that match the ones it uses:
bash
psql -d sql_practice -f window-functions/row_number.sql
Example

Number the employees within each hire date:

sql
SELECT
    employee_id,
    hire_date,
    ROW_NUMBER() OVER (PARTITION BY hire_date ORDER BY employee_id) AS row_num
FROM employees;
Data

This repository is for practice and should contain only sample or made-up data.
