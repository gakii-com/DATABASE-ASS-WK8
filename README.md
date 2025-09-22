📚 Library Management System – MySQL Database
📖 Overview

This project implements a relational database for managing a Library System using MySQL.

It covers:

Member registration and management

Books, authors, and categories

Book loans and returns

Fines for overdue books

The design includes well-structured tables, constraints, and relationships (One-to-One, One-to-Many, Many-to-Many).

🗄️ Database Schema
Entities & Relationships

Members: Library members who borrow books.

Authors: Writers of books.

Categories: Classification of books (e.g., Fiction, Science).

Books: Books in the library, linked to categories.

Book_Authors: Many-to-Many relationship between books and authors.

Loans: Tracks borrowing activity (who borrowed which book).

Fines: Linked one-to-one with loans if overdue.

Relationship Types

One-to-One → loans ↔ fines

One-to-Many → members → loans, categories → books

Many-to-Many → books ↔ authors

⚙️ Installation & Setup

Clone or download the project.

Open MySQL Workbench, phpMyAdmin, or terminal.

Run the SQL script:

mysql -u your_username -p < library_management.sql


This will:

Create the database library_db

Create all required tables with relationships

🗂️ File Structure
📁 Library-Management-System
 ├── library_management.sql   # Database schema (DDL)
 └── README.md                # Project documentation

✅ Features

Enforces constraints:

PRIMARY KEY, FOREIGN KEY, NOT NULL, UNIQUE, CHECK

Supports book borrowing & returning

Tracks fines for late returns

Prevents duplicate author entries

Ensures data integrity across relationships

🚀 Example Extensions

You can extend this database by adding:

Stored Procedures (e.g., auto-fine calculation)

Triggers (e.g., update available copies when a loan is created)

Views (e.g., overdue loans list)

Sample Data Inserts for testing
