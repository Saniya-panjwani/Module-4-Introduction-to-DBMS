--                     -------- EXTRA LAB PRACTICE --------------

-- Create a database called library_db and a table books with columns: book_id,
-- title, author, publisher, year_of_publication, and price. Insert five records into
-- the table.
create database library_db;
USE library_db;

CREATE TABLE books (
    book_id INT PRIMARY KEY,
    title VARCHAR(200) NOT NULL,
    author VARCHAR(100) NOT NULL,
    publisher VARCHAR(100),
    year_of_publication INT,
    price DECIMAL(8,2)
);
INSERT INTO books (book_id, title, author, publisher, year_of_publication, price)
VALUES 
(1, 'The Alchemist', 'Paulo Coelho', 'HarperCollins', 1988, 350.00),
(2, '1984', 'George Orwell', 'Secker & Warburg', 1949, 299.00),
(3, 'To Kill a Mockingbird', 'Harper Lee', 'J.B. Lippincott & Co.', 1960, 450.00),
(4, 'The Great Gatsby', 'F. Scott Fitzgerald', 'Charles Scribner''s Sons', 1925, 400.00),
(5, 'Wings of Fire', 'A.P.J. Abdul Kalam', 'Universities Press', 1999, 500.00);

-- Lab 4: Create a table members in library_db with columns: member_id, member_name,
-- date_of_membership, and email. Insert five records into this table.
CREATE TABLE members (
    member_id INT PRIMARY KEY,
    member_name VARCHAR(100) NOT NULL,
    date_of_membership DATE NOT NULL,
    email VARCHAR(100) UNIQUE
);
INSERT INTO members (member_id, member_name, date_of_membership, email)
VALUES
(1, 'Ravi Kumar', '2023-01-15', 'ravi.kumar@example.com'),
(2, 'Anita Sharma', '2023-02-10', 'anita.sharma@example.com'),
(3, 'Mohit Singh', '2023-03-05', 'mohit.singh@example.com'),
(4, 'Priya Patel', '2023-04-20', 'priya.patel@example.com'),
(5, 'Sonia Mehra', '2023-05-18', 'sonia.mehra@example.com');

-- Retrieve all members who joined the library before 2022. Use appropriate SQL syntax
-- with WHERE and ORDER BY.
SELECT member_id, member_name, date_of_membership, email
FROM members
WHERE date_of_membership < '2022-01-01'
ORDER BY date_of_membership ASC;

-- Lab 4: Write SQL queries to display the titles of books published by a specific author. Sort the
-- results by year_of_publication in descending order.
SELECT title, author, year_of_publication
FROM books
WHERE author = 'George Orwell'
ORDER BY year_of_publication DESC;

--  Add a CHECK constraint to ensure that the price of books in the books table is
-- greater than 0.
ALTER TABLE books
ADD CONSTRAINT chk_price_positive
CHECK (price > 0);

--  Lab 4: Modify the members table to add a UNIQUE constraint on the email column,
-- ensuring that each member has a unique email address
ALTER TABLE members
ADD CONSTRAINT unique_email
UNIQUE (email);

--  Create a table authors with the following columns: author_id, first_name,
-- last_name, and country. Set author_id as the primary key.
CREATE TABLE authors (
    author_id INT PRIMARY KEY,
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    country VARCHAR(100)
);

--  Lab 4: Create a table publishers with columns: publisher_id, publisher_name,
-- contact_number, and address. Set publisher_id as the primary key and
-- contact_number as unique.
CREATE TABLE publishers (
    publisher_id INT PRIMARY KEY,
    publisher_name VARCHAR(150) NOT NULL,
    contact_number VARCHAR(20) UNIQUE,
    address VARCHAR(255)
);

-- Add a new column genre to the books table. Update the genre for all existing
-- records.
-- Add new column
ALTER TABLE books
ADD COLUMN genre VARCHAR(50);

-- Update genre for existing records
UPDATE books
SET genre = CASE 
    WHEN title = 'The Alchemist' THEN 'Fiction'
    WHEN title = '1984' THEN 'Dystopian'
    WHEN title = 'To Kill a Mockingbird' THEN 'Classic'
    WHEN title = 'The Great Gatsby' THEN 'Classic'
    WHEN title = 'Wings of Fire' THEN 'Autobiography'
    ELSE 'General'
END;

--  Lab 4: Modify the members table to increase the length of the email column to 100
-- characters.
 ALTER TABLE members
MODIFY COLUMN email VARCHAR(100) NOT NULL;

-- Drop the publishers table from the database after verifying its structure.
DESCRIBE publishers;
drop table publishers;

--  Lab 4: Create a backup of the members table and then drop the original members table.
CREATE TABLE members_backup AS
SELECT * FROM members;
DROP TABLE members;

-- : Insert three new authors into the authors table, then update the last name of one of
-- the authors.
INSERT INTO authors (author_id, first_name, last_name, country)
VALUES 
(1, 'Chetan', 'Bhagat', 'India'),
(2, 'J.K.', 'Rowling', 'United Kingdom'),
(3, 'Dan', 'Brown', 'USA');

UPDATE authors
SET last_name = 'Sharma'
WHERE author_id = 1;

--  Lab 5: Delete a book from the books table where the price is higher than $100.
DELETE FROM books
WHERE price > 100;

-- : Update the year_of_publication of a book with a specific book_id.
UPDATE books
SET year_of_publication = 2005
WHERE book_id = 3;

--  Lab 4: Increase the price of all books published before 2015 by 10%.
UPDATE books
SET price = price * 1.10
WHERE year_of_publication < 2015;

-- Remove all members who joined before 2020 from the members table.

CREATE TABLE books_backup AS
SELECT * FROM books;

DELETE FROM members_backup
WHERE date_of_membership < '2020-01-01';


--  Lab 4: Delete all books that have a NULL value in the author column.
DELETE FROM books
WHERE author IS NULL;

-- Write a query to retrieve all books with price between $50 and $100
SELECT *
FROM books
WHERE price BETWEEN 50 AND 100;

--  Lab 5: Retrieve the list of books sorted by author in ascending order and limit the results
-- to the top 3 entries.
SELECT *
FROM books
ORDER BY author ASC
LIMIT 3;

-- : Grant SELECT permission to a user named librarian on the books table.
CREATE USER 'librarian'@'localhost' IDENTIFIED BY 'password123';

GRANT SELECT
ON library_db.books
TO 'librarian'@'localhost';

--  Lab 4: Grant INSERT and UPDATE permissions to the user admin on the members table
CREATE USER 'admin'@'localhost' IDENTIFIED BY 'password123';

GRANT INSERT, UPDATE
ON library_db.members_backup
TO 'admin'@'localhost';

-- Revoke the INSERT privilege from the user librarian on the books table.
REVOKE INSERT
ON library_db.books
FROM 'librarian'@'localhost';

-- Lab 4: Revoke all permissions from user admin on the members table.
REVOKE ALL PRIVILEGES
ON library_db.members_backup
FROM 'admin'@'localhost';

--  Use COMMIT after inserting multiple records into the books table, then make another
-- insertion and perform a ROLLBACK.
-- Start a transaction
use library_db;
START TRANSACTION;

-- Insert multiple records
INSERT INTO books (book_id, title, author, publisher, year_of_publication, price)
VALUES 
(6, 'The Hobbit', 'J.R.R. Tolkien', 'George Allen & Unwin', 1937, 400.00),
(7, 'Pride and Prejudice', 'Jane Austen', 'T. Egerton', 1813, 350.00);

-- Commit these inserts permanently
COMMIT;

-- Insert another record
INSERT INTO books (book_id, title, author, publisher, year_of_publication, price)
VALUES (8, 'The Catcher in the Rye', 'J.D. Salinger', 'Little, Brown and Company', 1951, 300.00);

-- Rollback the last insertion (book_id = 8)
ROLLBACK;

-- Lab 4: Set a SAVEPOINT before making updates to the members table, perform some
-- updates, and then roll back to the SAVEPOINT.
-- Start a transaction
START TRANSACTION;

-- Set a savepoint before updates
SAVEPOINT before_member_updates;

-- Perform some updates
UPDATE members_backup
SET member_name = 'Ravi Kumar Updated'
WHERE member_id = 1;

UPDATE members_backup
SET email = 'anita.sharma.new@example.com'
WHERE member_id = 2;

-- Rollback to the savepoint (undo updates above)
ROLLBACK TO before_member_updates;

-- Commit the transaction (nothing changed in this case)
COMMIT;

-- Perform an INNER JOIN between books and authors tables to display the title
-- of books and their respective authors' names.
SELECT 
    b.title AS Book_Title,
    CONCAT(a.first_name, ' ', a.last_name) AS Author_Name
FROM books b
INNER JOIN authors a
ON b.author = CONCAT(a.first_name, ' ', a.last_name);

--  Lab 4: Use a FULL OUTER JOIN to retrieve all records from the books and authors tables,
-- including those with no matching entries in the other table.
SELECT 
    b.title AS Book_Title,
    CONCAT(a.first_name, ' ', a.last_name) AS Author_Name
FROM books b
LEFT JOIN authors a
ON b.author = CONCAT(a.first_name, ' ', a.last_name)

UNION

SELECT 
    b.title AS Book_Title,
    CONCAT(a.first_name, ' ', a.last_name) AS Author_Name
FROM books b
RIGHT JOIN authors a
ON b.author = CONCAT(a.first_name, ' ', a.last_name);

--  Group books by genre and display the total number of books in each genre.
SELECT 
    genre,
    COUNT(*) AS total_books
FROM books
GROUP BY genre;

--  Lab 4: Group members by the year they joined and find the number of members who joined
-- each year.
SELECT 
    YEAR(date_of_membership) AS joining_year,
    COUNT(*) AS total_members
FROM members_backup
GROUP BY YEAR(date_of_membership)
ORDER BY joining_year ASC;

-- Write a stored procedure to retrieve all books by a particular author.
DELIMITER $$

CREATE PROCEDURE get_books_by_author(IN author_name VARCHAR(100))
BEGIN
    SELECT *
    FROM books
    WHERE author = author_name;
END$$

DELIMITER ;

-- Example call:
CALL get_books_by_author('George Orwell');

--  Lab 4: Write a stored procedure that takes book_id as an argument and returns the price
-- of the book
DELIMITER $$

CREATE PROCEDURE get_book_price(IN b_id INT)
BEGIN
    SELECT title, price
    FROM books
    WHERE book_id = b_id;
END$$

DELIMITER ;

-- Example call:
CALL get_book_price(3);

-- : Create a view to show only the title, author, and price of books from the books
-- table.
CREATE VIEW books_view AS
SELECT title, author, price
FROM books;

--  Lab 4: Create a view to display members who joined before 2020.
CREATE VIEW members_before_2020 AS
SELECT *
FROM members_backup
WHERE date_of_membership < '2020-01-01';

--  Create a trigger to automatically update the last_modified timestamp of the
-- books table whenever a record is updated.
ALTER TABLE books
ADD COLUMN last_modified TIMESTAMP DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP;

DELIMITER $$

CREATE TRIGGER trg_books_update
BEFORE UPDATE ON books
FOR EACH ROW
BEGIN
    SET NEW.last_modified = CURRENT_TIMESTAMP;
END$$

DELIMITER ;

--  Lab 4: Create a trigger that inserts a log entry into a log_changes table whenever a
-- DELETE operation is performed on the books table.
CREATE TABLE log_changes (
    log_id INT AUTO_INCREMENT PRIMARY KEY,
    book_id INT,
    operation VARCHAR(20),
    change_time TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
DELIMITER $$

CREATE TRIGGER trg_books_delete
AFTER DELETE ON books
FOR EACH ROW
BEGIN
    INSERT INTO log_changes (book_id, operation)
    VALUES (OLD.book_id, 'DELETE');
END$$

DELIMITER ;

-- : Write a PL/SQL block to insert a new book into the books table and display a
-- confirmation message.
DELIMITER $$

BEGIN
INSERT INTO books (book_id, title, author, publisher, year_of_publication, price)
VALUES (9, 'The Silent Patient', 'Alex Michaelides', 'Celadon Books', 2019, 400.00);
    
    -- Display confirmation
    SELECT 'New book inserted successfully!' AS Message;
END$$

DELIMITER ;

--  Lab 4: Write a PL/SQL block to display the total number of books in the books table