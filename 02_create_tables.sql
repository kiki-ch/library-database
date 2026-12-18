USE Library;

CREATE TABLE Book (
    ISBN VARCHAR(20) PRIMARY KEY,
    title VARCHAR(50),
    publisherID INT,
    publicationDate DATETIME,
    genre VARCHAR(50)
);

CREATE TABLE Author (
    authorID INT PRIMARY KEY,
    authorName VARCHAR(100),
    email VARCHAR(100),
    age INT,
    country VARCHAR(50)
);

CREATE TABLE Publisher (
    publisherID INT PRIMARY KEY,
    publisherName VARCHAR(100),
    foundationYear INT,
    website VARCHAR(255)
);

CREATE TABLE Member (
    memberID INT PRIMARY KEY,
    name VARCHAR(100),
    email VARCHAR(100),
    phone VARCHAR(20),
    address VARCHAR(255)
);

CREATE TABLE WrittenBy (
    ISBN VARCHAR(20),
    authorID INT,
    PRIMARY KEY (ISBN, authorID),
    FOREIGN KEY (ISBN) REFERENCES Book(ISBN),
    FOREIGN KEY (authorID) REFERENCES Author(authorID)
);

CREATE TABLE BookLoans (
    loanID INT PRIMARY KEY,
    ISBN VARCHAR(20),
    memberID INT,
    borrowDate DATE,
    returnDate DATE,
    dueDate DATE,
    FOREIGN KEY (ISBN) REFERENCES Book(ISBN),
    FOREIGN KEY (memberID) REFERENCES Member(memberID)
);
