-- ============================================================
-- 1. Create Database
-- ============================================================
DROP DATABASE IF EXISTS library_db;
CREATE DATABASE library_db
  CHARACTER SET utf8mb4
  COLLATE utf8mb4_unicode_ci;
USE library_db;

-- ============================================================
-- 2. Members
-- ============================================================
CREATE TABLE members (
  member_id INT AUTO_INCREMENT PRIMARY KEY,
  first_name VARCHAR(100) NOT NULL,
  last_name VARCHAR(100) NOT NULL,
  email VARCHAR(150) NOT NULL UNIQUE,
  phone VARCHAR(50) UNIQUE,
  join_date DATE NOT NULL DEFAULT (CURRENT_DATE),
  is_active TINYINT(1) NOT NULL DEFAULT 1
);

-- ============================================================
-- 3. Authors
-- ============================================================
CREATE TABLE authors (
  author_id INT AUTO_INCREMENT PRIMARY KEY,
  first_name VARCHAR(100) NOT NULL,
  last_name VARCHAR(100) NOT NULL,
  birth_year INT,
  UNIQUE (first_name, last_name, birth_year) -- prevent duplicates
);

-- ============================================================
-- 4. Categories
-- ============================================================
CREATE TABLE categories (
  category_id INT AUTO_INCREMENT PRIMARY KEY,
  name VARCHAR(100) NOT NULL UNIQUE,
  description TEXT
);

-- ============================================================
-- 5. Books
-- ============================================================
CREATE TABLE books (
  book_id INT AUTO_INCREMENT PRIMARY KEY,
  title VARCHAR(200) NOT NULL,
  isbn VARCHAR(20) NOT NULL UNIQUE,
  published_year INT,
  category_id INT,
  available_copies INT NOT NULL DEFAULT 1 CHECK (available_copies >= 0),
  CONSTRAINT fk_books_category FOREIGN KEY (category_id) REFERENCES categories(category_id) ON DELETE SET NULL
);

-- ============================================================
-- 6. Book_Authors (Many-to-Many)
-- ============================================================
CREATE TABLE book_authors (
  book_id INT NOT NULL,
  author_id INT NOT NULL,
  PRIMARY KEY (book_id, author_id),
  CONSTRAINT fk_ba_book FOREIGN KEY (book_id) REFERENCES books(book_id) ON DELETE CASCADE,
  CONSTRAINT fk_ba_author FOREIGN KEY (author_id) REFERENCES authors(author_id) ON DELETE CASCADE
);

-- ============================================================
-- 7. Loans (Member borrows Book)
-- ============================================================
CREATE TABLE loans (
  loan_id INT AUTO_INCREMENT PRIMARY KEY,
  member_id INT NOT NULL,
  book_id INT NOT NULL,
  loan_date DATE NOT NULL DEFAULT (CURRENT_DATE),
  due_date DATE NOT NULL,
  return_date DATE,
  CONSTRAINT fk_loans_member FOREIGN KEY (member_id) REFERENCES members(member_id) ON DELETE CASCADE,
  CONSTRAINT fk_loans_book FOREIGN KEY (book_id) REFERENCES books(book_id) ON DELETE CASCADE
);

-- ============================================================
-- 8. Fines (One-to-One with Loan)
-- ============================================================
CREATE TABLE fines (
  fine_id INT AUTO_INCREMENT PRIMARY KEY,
  loan_id INT NOT NULL UNIQUE, -- One-to-One relationship
  amount DECIMAL(8,2) NOT NULL CHECK (amount >= 0),
  paid TINYINT(1) NOT NULL DEFAULT 0,
  CONSTRAINT fk_fines_loan FOREIGN KEY (loan_id) REFERENCES loans(loan_id) ON DELETE CASCADE
);

-- ============================================================
-- 9. Insert Sample Data
-- ============================================================

-- Members
INSERT INTO members (first_name, last_name, email, phone)
VALUES 
('Alice', 'Johnson', 'alice@example.com', '0712345678'),
('Bob', 'Smith', 'bob@example.com', '0723456789');

-- Authors
INSERT INTO authors (first_name, last_name, birth_year)
VALUES 
('George', 'Orwell', 1903),
('J.K.', 'Rowling', 1965),
('Chinua', 'Achebe', 1930);

-- Categories
INSERT INTO categories (name, description)
VALUES 
('Fiction', 'Novels and fictional works'),
('Non-fiction', 'Biographies, essays, and real accounts'),
('Children', 'Books for young readers');

-- Books
INSERT INTO books (title, isbn, published_year, category_id, available_copies)
VALUES
('1984', 'ISBN-1001', 1949, 1, 5),
('Harry Potter and the Philosopher''s Stone', 'ISBN-2001', 1997, 3, 3),
('Things Fall Apart', 'ISBN-3001', 1958, 1, 4);

-- Book-Authors
INSERT INTO book_authors (book_id, author_id)
VALUES
(1, 1), -- 1984 by George Orwell
(2, 2), -- Harry Potter by J.K. Rowling
(3, 3); -- Things Fall Apart by Chinua Achebe

-- Loans
INSERT INTO loans (member_id, book_id, loan_date, due_date)
VALUES
(1, 1, '2025-09-01', '2025-09-15'),
(2, 2, '2025-09-05', '2025-09-20');

-- Fines
INSERT INTO fines (loan_id, amount, paid)
VALUES
(1, 200.00, 0);
