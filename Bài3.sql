use session03;

create table CUSTOMERS (
	CustomerID int primary key AUTO_increment,
    FullName varchar(100),
    Email varchar(100),
    City varchar(50),
    LastPurchaseDate DATE,
    `Status` varchar(20),
    Gender varchar(10),
    DateOfBirth DATE,
    Points int,
    Address varchar(255)
);

INSERT INTO CUSTOMERS(FullName, Email, City, LastPurchaseDate, `Status`)
VALUES 
('Nguyen Van A', 'anv@gmail.com', 'Ha Noi', '2025-05-20', 'Active'),
('Tran Thi B', 'btt@gmail.com', 'Ha Noi', '2025-02-10', 'Active'),
('Le Van C', null, 'Ha Noi', '2025-01-15', 'Active'),
('Pham Minh D', 'dpm@gmail.com', 'Ha Noi', '2025-12-01', 'Locked'),
('Hoang An E', 'eha@gmail.com', 'TP HCM', '2025-03-01', 'Active');

SELECT FullName, Email, City, LastPurchaseDate
FROM CUSTOMERS
WHERE `status` <> 'locked' AND not email is null AND City = 'Ha Noi'
AND LastPurchaseDate <= DATE_SUB('2026-04-01', INTERVAL 6 MONTH);

