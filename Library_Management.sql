

CREATE DATABASE Library_Management_System;

USE Library_Management_System;



CREATE TABLE Authors (
    author_id INT PRIMARY KEY AUTO_INCREMENT,
    author_name VARCHAR(100) NOT NULL
);



CREATE TABLE Categories (
    category_id INT PRIMARY KEY AUTO_INCREMENT,
    category_name VARCHAR(100) NOT NULL
);



CREATE TABLE Books (
    book_id INT PRIMARY KEY AUTO_INCREMENT,
    title VARCHAR(150) NOT NULL,
    author_id INT,
    category_id INT,
    published_year YEAR,
    available_copies INT DEFAULT 1,

    FOREIGN KEY (author_id)
    REFERENCES Authors(author_id),

    FOREIGN KEY (category_id)
    REFERENCES Categories(category_id)
);


CREATE TABLE Members (
    member_id INT PRIMARY KEY AUTO_INCREMENT,
    member_name VARCHAR(100) NOT NULL,
    email VARCHAR(100) UNIQUE,
    phone VARCHAR(15),
    join_date DATE
);



CREATE TABLE Issued_Books (
    issue_id INT PRIMARY KEY AUTO_INCREMENT,
    member_id INT,
    book_id INT,
    issue_date DATE,
    return_date DATE,

    FOREIGN KEY (member_id)
    REFERENCES Members(member_id),

    FOREIGN KEY (book_id)
    REFERENCES Books(book_id)
);


INSERT INTO Authors(author_name)
VALUES
('Abdul Kalam'),
('Chetan Bhagat'),
('James Clear'),
('Robin Sharma'),
('J.K. Rowling');



INSERT INTO Categories(category_name)
VALUES
('Science'),
('Fiction'),
('Self Help'),
('Motivation'),
('Fantasy');


INSERT INTO Books
(title, author_id, category_id, published_year, available_copies)

VALUES
('Wings of Fire',1,1,1999,5),

('Half Girlfriend',2,2,2014,4),

('Atomic Habits',3,3,2018,10),

('The Monk Who Sold His Ferrari',4,4,2003,7),

('Harry Potter',5,5,2001,12);



INSERT INTO Members
(member_name, email, phone, join_date)

VALUES
('Rahul','rahul@gmail.com','9876543210','2025-01-10'),

('Priya','priya@gmail.com','9876543211','2025-02-15'),

('Arun','arun@gmail.com','9876543212','2025-03-20'),

('Divya','divya@gmail.com','9876543213','2025-04-01');



INSERT INTO Issued_Books
(member_id, book_id, issue_date, return_date)

VALUES
(1,1,'2025-05-01','2025-05-10'),

(2,3,'2025-05-03','2025-05-15'),

(3,5,'2025-05-05','2025-05-20'),

(4,2,'2025-05-07','2025-05-18');


SELECT * FROM Authors;

SELECT * FROM Categories;

SELECT * FROM Books;

SELECT * FROM Members;

SELECT * FROM Issued_Books;



SELECT * FROM Books
WHERE available_copies > 5;


SELECT * FROM Books
ORDER BY published_year DESC;



UPDATE Books
SET available_copies = 15
WHERE book_id = 1;



DELETE FROM Issued_Books
WHERE issue_id = 4;

-- ============================================
-- INNER JOIN
-- ============================================

SELECT
    b.book_id,
    b.title,
    a.author_name,
    c.category_name,
    b.available_copies

FROM Books b

INNER JOIN Authors a
ON b.author_id = a.author_id

INNER JOIN Categories c
ON b.category_id = c.category_id;

-- ============================================
-- MEMBER + ISSUED BOOK DETAILS
-- ============================================

SELECT
    m.member_name,
    b.title,
    ib.issue_date,
    ib.return_date

FROM Issued_Books ib

INNER JOIN Members m
ON ib.member_id = m.member_id

INNER JOIN Books b
ON ib.book_id = b.book_id;

-- ============================================
-- COUNT TOTAL BOOKS
-- ============================================

SELECT COUNT(*) AS total_books
FROM Books;

-- ============================================
-- MAXIMUM AVAILABLE COPIES
-- ============================================

SELECT MAX(available_copies) AS highest_copies
FROM Books;

-- ============================================
-- MINIMUM AVAILABLE COPIES
-- ============================================

SELECT MIN(available_copies) AS lowest_copies
FROM Books;

-- ============================================
-- AVERAGE AVAILABLE COPIES
-- ============================================

SELECT AVG(available_copies) AS average_copies
FROM Books;

-- ============================================
-- SUM OF ALL COPIES
-- ============================================

SELECT SUM(available_copies) AS total_available_books
FROM Books;

-- ============================================
-- GROUP BY
-- ============================================

SELECT
    category_id,
    COUNT(*) AS total_books

FROM Books

GROUP BY category_id;

-- ============================================
-- HAVING
-- ============================================

SELECT
    category_id,
    COUNT(*) AS total_books

FROM Books

GROUP BY category_id

HAVING COUNT(*) >= 1;

-- ============================================
-- SUBQUERY
-- ============================================

SELECT title
FROM Books

WHERE available_copies =
(
    SELECT MAX(available_copies)
    FROM Books
);

-- ============================================
-- LIKE OPERATOR
-- ============================================

SELECT *
FROM Members

WHERE member_name LIKE 'R%';

-- ============================================
-- BETWEEN
-- ============================================

SELECT *
FROM Books

WHERE published_year BETWEEN 2000 AND 2020;

-- ============================================
-- IN OPERATOR
-- ============================================

SELECT *
FROM Categories

WHERE category_name IN ('Science','Fantasy');

-- ============================================
-- CREATE VIEW
-- ============================================

CREATE VIEW Book_Details AS

SELECT
    b.book_id,
    b.title,
    a.author_name,
    c.category_name,
    b.published_year

FROM Books b

JOIN Authors a
ON b.author_id = a.author_id

JOIN Categories c
ON b.category_id = c.category_id;

-- ============================================
-- VIEW DATA
-- ============================================

SELECT * FROM Book_Details;

-- ============================================
-- STORED PROCEDURE
-- ============================================

DELIMITER $$

CREATE PROCEDURE GetAllBooks()

BEGIN

    SELECT * FROM Books;

END $$

DELIMITER ;

-- ============================================
-- CALL PROCEDURE
-- ============================================

CALL GetAllBooks();

-- ============================================
-- TRIGGER
-- ============================================

DELIMITER $$

CREATE TRIGGER reduce_book_count

AFTER INSERT ON Issued_Books

FOR EACH ROW

BEGIN

    UPDATE Books

    SET available_copies = available_copies - 1

    WHERE book_id = NEW.book_id;

END $$

DELIMITER ;

-- ============================================
-- TEST TRIGGER
-- ============================================

INSERT INTO Issued_Books
(member_id, book_id, issue_date, return_date)

VALUES
(1,2,'2025-05-25','2025-06-01');

-- ============================================
-- CHECK BOOK COPIES AFTER TRIGGER
-- ============================================

SELECT * FROM Books;

-- ============================================
-- DROP VIEW
-- ============================================

DROP VIEW Book_Details;

-- ============================================
-- DROP PROCEDURE
-- ============================================

DROP PROCEDURE GetAllBooks;

-- ============================================
-- DROP TRIGGER
-- ============================================

DROP TRIGGER reduce_book_count;