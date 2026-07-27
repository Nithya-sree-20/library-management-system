# Library Management System (PostgreSQL)

A relational database project for managing book borrowing in a college library — tracks students, books, staff, and borrow/return records.

## Schema

- **students** — id, name, department, year of study, phone number
- **books** — id, book name, author, category, total copies
- **staff** — id, name, phone number
- **borrow** — links students, books, and staff together with borrow date, due date, and return date (junction table)

Relationships:
- One student can have many borrow records
- One book can appear in many borrow records
- One staff member can issue many borrow records

## Features Covered

- Table design with primary keys and foreign keys
- Sample data across all 4 tables
- 20 SQL queries covering:
  - Filtering (`WHERE`)
  - Joins (`INNER JOIN`, `LEFT JOIN`)
  - Aggregation (`COUNT`, `GROUP BY`, `HAVING`)
  - Date calculations
  - Sorting and limiting results
  - Subqueries
  - `UPDATE` statements

## Highlights

- Find overdue books: unreturned books past their due date
- Find students who never borrowed a book (using `LEFT JOIN`)
- Find the staff member who issued the most books

## Files

- `schema.sql` — table creation
- `sample_data.sql` — sample records
- `queries.sql` — practice queries with comments
