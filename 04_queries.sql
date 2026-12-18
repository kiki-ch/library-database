USE Library;


SELECT * FROM Book;


SELECT * FROM Author;


SELECT * FROM Publisher;

SELECT * FROM Member;


SELECT Book.title, Publisher.publisherName
FROM Book
JOIN Publisher ON Book.publisherID = Publisher.publisherID;


SELECT Book.title, Author.authorName
FROM Book
JOIN WrittenBy ON Book.ISBN = WrittenBy.ISBN
JOIN Author ON WrittenBy.authorID = Author.authorID;


SELECT COUNT(*) AS total_books
FROM Book;


SELECT COUNT(*) AS total_authors
FROM Author;


SELECT COUNT(*) AS total_members
FROM Member;

SELECT Member.name, Book.title, BookLoans.borrowDate
FROM BookLoans
JOIN Member ON BookLoans.memberID = Member.memberID
JOIN Book ON BookLoans.ISBN = Book.ISBN;
