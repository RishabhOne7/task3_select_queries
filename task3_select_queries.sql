-- Step 1: Create Database (MySQL users ke liye)
CREATE DATABASE LibraryDB;
USE LibraryDB;

-- Step 2: Create Table
CREATE TABLE Books (
    BookID INT PRIMARY KEY,
    Title VARCHAR(100),
    Author VARCHAR(50),
    Price INT,
    Year INT
);

-- Step 3: Insert Sample Data
INSERT INTO Books VALUES
(1, 'SQL Basics', 'John Smith', 300, 2021),
(2, 'Learn Python', 'David Miller', 450, 2020),
(3, 'Data Analytics', 'Sarah Johnson', 500, 2022),
(4, 'Web Development', 'John Smith', 350, 2019),
(5, 'Machine Learning', 'Alex Brown', 700, 2023);

-- Step 4: Run SELECT Queries

-- 1. All columns
SELECT * FROM Books;

-- 2. Specific columns
SELECT Title, Author FROM Books;

-- 3. Filtering with WHERE
SELECT * FROM Books WHERE Price > 400;

-- 4. Using AND / OR
SELECT * FROM Books WHERE Author = 'John Smith' AND Price < 400;

-- 5. LIKE for pattern matching
SELECT * FROM Books WHERE Title LIKE '%Python%';

-- 6. BETWEEN for range
SELECT * FROM Books WHERE Price BETWEEN 300 AND 500;

-- 7. ORDER BY ASC / DESC
SELECT * FROM Books ORDER BY Price ASC;
SELECT * FROM Books ORDER BY Price DESC;

-- 8. LIMIT
SELECT * FROM Books LIMIT 3;

-- 9. IN operator
SELECT * FROM Books WHERE Author IN ('John Smith', 'Alex Brown');

-- 10. Aliasing
SELECT Title AS Book_Name, Price AS Cost FROM Books;

-- 11. DISTINCT
SELECT DISTINCT Author FROM Books;
