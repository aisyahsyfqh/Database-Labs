create database XYZSport ;
use XYZSport ;

CREATE TABLE Salesman (
    SalesmanID VARCHAR(10) PRIMARY KEY,
    SalesmanName VARCHAR(100) NOT NULL
) ENGINE=InnoDB;

CREATE TABLE Customer (
    CustomerCode VARCHAR(10) PRIMARY KEY,
    CustomerName VARCHAR(100) NOT NULL,
    Address VARCHAR(200),
    Postcode VARCHAR(10),
    City VARCHAR(50),
    State VARCHAR(50),
    HPTelephone VARCHAR(15),
    Email VARCHAR(100),
    SalesmanID VARCHAR(10),
    FOREIGN KEY (SalesmanID) REFERENCES Salesman(SalesmanID)
) ENGINE=InnoDB;

CREATE TABLE Orders (
    OrderNo VARCHAR(10) PRIMARY KEY,
    OrderType VARCHAR(50),
    OrderDate DATE,
    DeliveryDate DATE,
    CustomerCode VARCHAR(10),
    FOREIGN KEY (CustomerCode) REFERENCES Customer(CustomerCode)
) ENGINE=InnoDB;

CREATE TABLE Item (
    ItemCode VARCHAR(20) PRIMARY KEY,
    ItemDescription VARCHAR(150),
    Unit VARCHAR(20),
    SellingPrice DECIMAL(10,2)
) ENGINE=InnoDB;

CREATE TABLE Order_Detail (
    OrderNo VARCHAR(10),
    ItemCode VARCHAR(20),
    OrderQuantity INT,
    Amount DECIMAL(10,2),
    PRIMARY KEY (OrderNo, ItemCode),
    FOREIGN KEY (OrderNo) REFERENCES Orders(OrderNo),
    FOREIGN KEY (ItemCode) REFERENCES Item(ItemCode)
) ENGINE=InnoDB;

INSERT INTO Salesman VALUES
('SLS200', 'Abdullah Razali'),
('SLS201', 'Ahmad Zaki');

INSERT INTO Customer VALUES 
('CS21578', 'Hakim Adlin', 'No 12, Lorong Kenari 1AU/5', '41200', 'Shah Alam', 'Selangor', '0133873030', 'hakim@gmail.com', 'SLS200'),
('CS30120', 'Aina Sofea', 'No 8, Jalan Meranti', '43000', 'Kajang', 'Selangor', '0145566778', 'aina@gmail.com', 'SLS201'),
('CS30287', 'Daniel Amir', 'No 15, Jalan Anggerik', '40150', 'Shah Alam', 'Selangor', '0167788990', 'daniel@gmail.com', 'SLS200');

INSERT INTO Item VALUES
('BL-2010', 'Lining B2010 Racket', 'piece', 200.00),
('YN-220', 'Yonex Carbonex 20 Racket', 'piece', 220.00),
('Nike-101', 'Dwi Layer Running Shoes', 'pair', 350.00);

INSERT INTO Orders VALUES
('1000021', 'Company Order', '2016-10-10', '2016-10-17', 'CS21578'),
('1000022', 'Personal Order', '2016-10-11', '2016-10-18', 'CS30120'),
('1000023', 'Company Order', '2016-10-12', '2016-10-20', 'CS30287');

INSERT INTO Order_Detail VALUES
('1000021', 'BL-2010', 10, 2000.00),
('1000021', 'YN-220', 10, 2200.00),
('1000022', 'Nike-101', 2, 700.00),
('1000023', 'BL-2010', 5, 1000.00);
