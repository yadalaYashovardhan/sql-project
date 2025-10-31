CREATE DATABASE LIBRARY;
USE LIBRARY;


-- 1 How many copies of the book titled "The Lost Tribe" are owned by the library branch whose name is "Sharpstown"?
select book_copies_no_of_Copies FROM `book copies`
where book_copies_BookID = (SELECT book_BookID
from books WHERE book_Title = 'The Lost Tribe')
and book_copies_BranchID = (SELECT library_branch_BranchID
from `library branch` WHERE library_branch_BranchName = 'Sharpstown');

-- 2 How many copies of the book titled "The Lost Tribe" are owned by each library branch?
SELECT library_branch_BranchName, book_copies_No_Of_Copies
FROM `book copies`
JOIN `books` ON book_copies_BookID = book_BookID
JOIN `library branch` ON book_copies_BranchID = library_branch_BranchID
WHERE book_Title = 'The Lost Tribe';

-- 3 Retrieve the names of all borrowers who do not have any books checked out.
select borrower_BorrowerName from borrower
left join `book loans` on borrower_CardNo = book_loans_CardNo
where book_loans_BookID is null;

-- 4 For each book that is loaned out from the "Sharpstown" branch and whose DueDate is 2/3/18, retrieve the book title, the borrower's name, and the borrower's address.
SELECT book_Title, borrower_BorrowerName, borrower_BorrowerAddress
FROM `book loans`
JOIN books ON book_loans_BookID = book_BookID
JOIN borrower ON book_loans_CardNo = borrower_CardNo
JOIN `library branch` ON book_loans_BranchID = library_branch_BranchID
WHERE library_branch_BranchName = 'Sharpstown'
AND book_loans_DueDate = '2018-03-02';
  
-- 5 For each library branch, retrieve the branch name and the total number of books loaned out from that branch.
SELECT library_branch_BranchName, 
COUNT('book_loans_LoansID')
FROM `library branch`
JOIN `book loans` ON library_branch_BranchID = book_loans_BranchID
GROUP BY library_branch_BranchName;

-- 6 Retrieve the names, addresses, and number of books checked out for all borrowers who have more than five books 
-- checked out.
SELECT borrower_BorrowerName, borrower_BorrowerAddress, 
COUNT('book_loans_BookID')
FROM borrower
JOIN `book loans` ON borrower_CardNo = book_loans_CardNo
GROUP BY borrower_CardNo, borrower_BorrowerName, borrower_BorrowerAddress
HAVING COUNT(book_loans_BookID) > 5;

-- 7 For each book authored by "Stephen King", retrieve the title and the number of copies owned by the library 
-- branch whose name is "Central".
SELECT book_Title, book_copies_No_Of_Copies
FROM authors
JOIN books ON book_authors_BookID = book_BookID
JOIN `book copies` ON book_BookID = book_copies_BookID
JOIN `library branch` ON book_copies_BranchID = library_branch_BranchID
WHERE book_authors_AuthorName = 'Stephen King'
AND library_branch_BranchName = 'Central';




ALTER TABLE `library branch` ADD COLUMN
library_branch_BranchID INT PRIMARY KEY AUTO_INCREMENT;
ALTER TABLE authors
RENAME COLUMN `ï»¿book_authors_BookID` TO `book_authors_BookID`;
