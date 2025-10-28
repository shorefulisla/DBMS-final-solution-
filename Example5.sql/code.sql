show databases;
use students;

-- Create all tables

CREATE TABLE Publisher (
    Name VARCHAR(50),
    Address VARCHAR(100),
    Phone VARCHAR(20)
);

CREATE TABLE Book (
    BookId VARCHAR(20),
    Title VARCHAR(100),
    PublisherName VARCHAR(50)
);

CREATE TABLE Book_Authors (
    BookId VARCHAR(20),
    AuthorName VARCHAR(100)
);

CREATE TABLE Library_Branch (
    BranchId VARCHAR(10),
    BranchName VARCHAR(100),
    Address VARCHAR(100)
);

CREATE TABLE Book_Copies (
    BookId VARCHAR(20),
    BranchId VARCHAR(10),
    No_Of_Copies INT
);

CREATE TABLE Borrower (
    CardNo VARCHAR(10),
    Name VARCHAR(50),
    Address VARCHAR(50),
    Phone VARCHAR(20)
);

CREATE TABLE Book_Loan (
    BookId VARCHAR(20),
    BranchId VARCHAR(10),
    CardNo VARCHAR(10),
    DateOut DATE,
    DueDate DATE
);

-- Insert data into Publisher
INSERT INTO Publisher VALUES
('PHI', '20 Delhi Super Market', '01715-454678'),
('Tata', 'North Kolkata', '0156-2345445'),
('Galgotia', 'Mumbai', '0192-203490');

-- Insert data into Book
INSERT INTO Book VALUES
('100.001cn', 'Computer Network', 'PHI'),
('100.002dsc', 'Database System', 'Tata'),
('100.003ds', 'Digital System', 'PHI'),
('100.004db', 'DBMS', 'PHI'),
('100.005ora', 'Oracle 2000', 'Galgotia');

-- Insert data into Book_Authors
INSERT INTO Book_Authors VALUES
('100.001cn', 'A S Tanenbaum'),
('100.002dsc', 'Silberschatz'),
('100.003ds', 'Ronald J Tocci'),
('100.004db', 'Ivan Bayross'),
('100.005ora', 'Ivan Bayross');

-- Insert data into Library_Branch
INSERT INTO Library_Branch VALUES
('1001', 'CSE Seminar Library', 'Rajshahi'),
('1002', 'RU Central Library', 'Rajshahi'),
('1003', 'DU Central Library', 'Dhaka');

-- Insert data into Book_Copies
INSERT INTO Book_Copies VALUES
('100.001cn', '1001', 2),
('100.001cn', '1002', 5),
('100.002dsc', '1001', 3),
('100.002dsc', '1002', 4),
('100.003ds', '1001', 3),
('100.003ds', '1003', 5),
('100.004db', '1001', 2),
('100.004db', '1002', 5),
('100.005ora', '1001', 2),
('100.005ora', '1002', 7);

-- Insert data into Borrower
INSERT INTO Borrower VALUES
('10001', 'Saidur', 'CSE', '01714-400567'),
('10002', 'Rafiq', 'PHYSICS', '0194-300456'),
('10003', 'Masud', 'CSE', '0156-345678'),
('10004', 'Nobir', 'ICT', '01199-203456');

-- Insert data into Book_Loan
INSERT INTO Book_Loan VALUES
('100.001cn', '1001', '10001', '2015-01-15', '2015-02-15'),
('100.001cn', '1002', '10002', '2015-01-25', '2015-02-25'),
('100.002dsc', '1001', '10003', '2015-02-20', '2015-03-20'),
('100.002dsc', '1002', '10004', '2015-03-15', '2015-04-15'),
('100.003ds', '1001', '10001', '2015-06-07', '2015-07-07'),
('100.003ds', '1003', '10002', '2015-10-15', '2015-11-15'),
('100.004db', '1001', '10003', '2015-10-25', '2015-11-25'),
('100.004db', '1002', '10004', '2015-11-15', '2015-12-15'),
('100.005ora', '1001', '10003', '2015-12-22', '2016-01-22'),
('100.005ora', '1002', '10001', '2015-12-25', '2016-01-25');

SELECT * FROM Book;
SELECT * FROM Book_Authors;
SELECT * FROM Book_Copies;
SELECT * FROM Library_Branch;
SELECT * FROM Borrower;
SELECT * FROM Book_Loan;

-- 1. How many copies of DBMS are owned by the “CSE Seminar Library”?
SELECT b.Title, bc.No_Of_Copies
FROM Book b
JOIN Book_Copies bc ON b.BookId = bc.BookId
JOIN Library_Branch lb ON bc.BranchId = lb.BranchId
WHERE b.Title = 'DBMS' AND lb.BranchName = 'CSE Seminar Library';

-- 2. How many copies of DBMS are owned by each library branch?
SELECT lb.BranchName, bc.No_Of_Copies
FROM Book b
JOIN Book_Copies bc ON b.BookId = bc.BookId
JOIN Library_Branch lb ON bc.BranchId = lb.BranchId
WHERE b.Title = 'DBMS';

-- 3. Retrieve names of borrowers who do not have any books checked out
SELECT Name
FROM Borrower
WHERE CardNo NOT IN (SELECT CardNo FROM Book_Loan);

-- 4. For each book loaned from “CSE Seminar Library” whose DueDate is today
SELECT b.Title, br.Name, br.Address
FROM Book b
JOIN Book_Loan bl ON b.BookId = bl.BookId
JOIN Borrower br ON bl.CardNo = br.CardNo
JOIN Library_Branch lb ON bl.BranchId = lb.BranchId
WHERE lb.BranchName = 'CSE Seminar Library' AND bl.DueDate = CURDATE();

-- 5. For each library branch, retrieve branch name and total number of books loaned
SELECT lb.BranchName, COUNT(bl.BookId) AS TotalLoaned
FROM Library_Branch lb
LEFT JOIN Book_Loan bl ON lb.BranchId = bl.BranchId
GROUP BY lb.BranchName;

-- 6. Borrowers who have more than two books checked out
SELECT br.Name, br.Address, COUNT(bl.BookId) AS BooksChecked
FROM Borrower br
JOIN Book_Loan bl ON br.CardNo = bl.CardNo
GROUP BY br.CardNo,br.Name, br.Address
HAVING COUNT(bl.BookId) > 2;

-- 7. Books authored by “Ivan Bayross” and copies in “RU Central Library”
SELECT b.Title, bc.No_Of_Copies
FROM Book b
JOIN Book_Authors ba ON b.BookId = ba.BookId
JOIN Book_Copies bc ON b.BookId = bc.BookId
JOIN Library_Branch lb ON bc.BranchId = lb.BranchId
WHERE ba.AuthorName = 'Ivan Bayross' AND lb.BranchName = 'RU Central Library';
