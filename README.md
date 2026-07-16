# Library Management System (SQL)

A relational database project for a library system, covering schema design, data manipulation, and querying in SQL. Built and tested in DBeaver.

## Overview

This project models a small library, tracking books, authors, genres, members, and loans. It demonstrates core SQL skills including table design with primary/foreign keys, data insertion and updates, filtering and sorting, joins, aggregate functions, and custom functions/stored procedures.

## Database Schema

The database (`LibrarySystem`) consists of five tables:

| Table | Description |
|---|---|
| `Authors` | Author details, including birth and death dates |
| `Genres` | List of book genres |
| `Books` | Book catalogue, linked to authors and genres, with replacement cost |
| `LibraryMembers` | Member details and join dates |
| `Loans` | Tracks which member has borrowed which book, loan/due/return dates, and return status |

**Relationships:**
- `Books.author_id` → `Authors.author_id`
- `Books.genre_id` → `Genres.genre_id`
- `Loans.member_id` → `LibraryMembers.member_id`
- `Loans.book_id` → `Books.book_id`

## Features Demonstrated

- **Schema creation** — tables using at least three data types (INT, VARCHAR, DATE, DECIMAL, BOOLEAN), with primary and foreign keys
- **Data insertion** — populating all five tables with sample data
- **Schema changes** — `ALTER TABLE` to add columns (e.g. `replacement_cost`, `email`) and constraints (`NOT NULL`, `UNIQUE`)
- **Data retrieval** — filtering with `WHERE`, `LIKE`, `BETWEEN`, and sorting with `ORDER BY`
- **Data updates and deletion** — `UPDATE` statements to backfill member emails, `DELETE` to remove a loan record
- **Aggregate functions** — `SUM`, `AVG`, `COUNT` for reporting on book costs and member sign-ups
- **Joins** — `LEFT JOIN`, `INNER JOIN`, and `RIGHT JOIN` across authors, books, genres, members, and loans
- **Built-in functions** — `CONCAT`, `RANK() OVER`, `DATE_FORMAT`, `DATEDIFF`
- **User-defined function** — `Calculate_Days_Overdue`, returning how many days overdue a loan is
- **Stored procedure** — `ChargeReplacementCost`, returning the replacement cost for a given loan

## Notes

- Some queries insert additional data partway through the script (e.g. new books and loans) to support later joins and calculations.
- The stored procedure was originally attempted with `DELIMITER` syntax, but DBeaver didn't accept it — both the original and working versions are left in the script for reference.

## Tools Used

- MySQL
- DBeaver
