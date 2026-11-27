CREATE TABLE Branch (
    BranchNo INT PRIMARY KEY,
    BranchName VARCHAR(50),
    OfficeNo VARCHAR(20),
    ContactPerson VARCHAR(50)
);

CREATE TABLE Driver (
    DriverNo INT PRIMARY KEY AUTO_INCREMENT,
    DriverName VARCHAR(100),
    JoinedDate DATE,
    BranchNo INT,
    FOREIGN KEY (BranchNo) REFERENCES Branch(BranchNo)
);

ALTER TABLE Driver AUTO_INCREMENT = 1001;

CREATE TABLE Vehicle (
    VehicleNo INT PRIMARY KEY AUTO_INCREMENT,
    PlateNumber VARCHAR(20),
    Model VARCHAR(50),
    Year INT,
    LastFleetMaintenance DATE
);

ALTER TABLE Vehicle AUTO_INCREMENT = 200001;

CREATE TABLE Job (
    JobID VARCHAR(20) PRIMARY KEY,
    Description VARCHAR(100),
    ServiceCharge DECIMAL(10,2),
    PartCharge DECIMAL(10,2),
    Unit VARCHAR(20)
);

CREATE TABLE Fleet (
    FleetNo INT PRIMARY KEY AUTO_INCREMENT,
    DriverNo INT,
    VehicleNo INT,
    FleetDate DATE,
    FleetType CHAR(2) DEFAULT '01',  
    FleetStatus VARCHAR(20),
    FOREIGN KEY (DriverNo) REFERENCES Driver(DriverNo),
    FOREIGN KEY (VehicleNo) REFERENCES Vehicle(VehicleNo)
);

ALTER TABLE Fleet AUTO_INCREMENT = 9000001;

CREATE TABLE FleetDetails (
    FleetNo INT,
    JobID VARCHAR(20),
    Quantity INT,
    ChargeAmount DECIMAL(10,2),
    PRIMARY KEY (FleetNo, JobID),
    FOREIGN KEY (FleetNo) REFERENCES Fleet(FleetNo),
    FOREIGN KEY (JobID) REFERENCES Job(JobID)
);

CREATE TABLE Billing (
    BillingNo INT PRIMARY KEY AUTO_INCREMENT,
    FleetNo INT,
    PaymentType VARCHAR(20),
    PaymentDate DATE,
    PaymentAmount DECIMAL(10,2),
    FOREIGN KEY (FleetNo) REFERENCES Fleet(FleetNo)
);

ALTER TABLE Billing AUTO_INCREMENT = 88000001;

INSERT INTO Branch (BranchNo, BranchName, OfficeNo, ContactPerson)
VALUES
(10, 'Kuala Terengganu', '09-6671020', 'Amri Aziz'),
(11, 'Kemaman', '09-6951234', 'Sharifah Syed Ali'),
(12, 'Besut', '09-6973490', 'Rohaiza Rahmad');

INSERT INTO Driver (DriverName, JoinedDate, BranchNo)
VALUES
('Mohd Hashim Ali', '2015-09-12', 10),
('Hamzah Razali', '2015-10-14', 11),
('Arif Fadillah', '2015-10-15', 12),
('Wan Haizan Wan Omar', '2015-11-02', 10),
('Badrulhisham Mokhtar', '2016-01-15', 11);


INSERT INTO Vehicle (PlateNumber, Model, Year, LastFleetMaintenance)
VALUES
('TBS1234', 'MAN SE', 2015, '2016-01-17'),
('TBS2021', 'MAN SE', 2015, '2016-01-04'),
('TBU5912', 'Hino Motors', 2015, '2016-01-15'),
('TBU9890', 'Isuzu Motors', 2016, '2016-01-15'),
('TBV2000', 'Hino Motors', 2016, '2016-02-26'),
('TBW7878', 'Hino Motors', 2016, '2015-12-02');


INSERT INTO Job (JobID, Description, ServiceCharge, PartCharge, Unit)
VALUES
('Lub-01', 'Lubricant Minor Svs', 100.00, 500.00, '1 unit'),
('Lub-02', 'Lubricant Major Svs', 200.00, 800.00, '1 unit'),
('Lub-03', 'Lubricant Major Svs + Break Lubricant', 500.00, 1200.00, '1 unit'),
('Part-01', 'Spare Part Service Minor', 300.00, 600.00, '1 unit'),
('Part-02', 'Spare Part Service Major', 300.00, 1400.00, '1 unit'),
('Part-03', 'Spare Part Service Overhaul', 1200.00, 8000.00, '1 unit'),
('AirC-01', 'Air-Cond Minor Maintenance', 400.00, 600.00, '1 unit'),
('AirC-02', 'Air-Cond Major Maintenance', 700.00, 1500.00, '1 unit'),
('AirC-03', 'Air-Cond Replacement', 600.00, 6000.00, '1 unit'),
('BA-01', 'Balancing & Alignment', 300.00, 100.00, '1 unit'),
('Tyre-01', 'Rotation', 150.00, 0.00, 'N.A'),
('Tyre-02', 'Tyres Replacement', 60.00, 1000.00, '1 unit'),
('WTY-01', 'Warranty Minor', 0.00, 0.00, '1 unit'),
('WTY-02', 'Warranty Major', 0.00, 0.00, '1 unit');


INSERT INTO Fleet (DriverNo, VehicleNo, FleetDate, FleetType, FleetStatus)
VALUES
(1001, 200001, '2015-10-10', '01', 'Closed'),
(1002, 200002, '2015-11-05', '01', 'Closed'),
(1004, 200003, '2015-11-17', '01', 'Closed'),
(1001, 200001, '2015-11-21', '02', 'WIP'),
(1003, 200004, '2015-11-25', '01', 'Closed'),
(1005, 200005, '2015-12-14', '01', 'Closed'),
(1001, 200006, '2015-12-16', '01', 'Closed'),
(1004, 200002, '2016-01-04', '01', 'Closed'),
(1005, 200003, '2016-01-15', '01', 'WIP'),
(1003, 200004, '2016-01-15', '02', 'WIP'),
(1001, 200001, '2016-01-17', '01', 'Open'),
(1002, 200005, '2016-02-26', '01', 'Open');


INSERT INTO FleetDetails (FleetNo, JobID, Quantity, ChargeAmount)
VALUES
(9000001, 'Lub-01', 1, 600.00),
(9000001, 'Part-01', 1, 900.00),
(9000002, 'Lub-01', 1, 600.00),
(9000002, 'Part-01', 1, 900.00),
(9000002, 'AirC-01', 1, 1000.00),
(9000003, 'Lub-02', 1, 1000.00),
(9000003, 'Part-02', 2, 3400.00),
(9000003, 'BA-01', 1, 400.00),
(9000004, 'AirC-03', 1, 0.00),
(9000005, 'Lub-03', 1, 1700.00),
(9000006, 'Lub-01', 1, 600.00),
(9000006, 'Part-01', 1, 900.00),
(9000007, 'Lub-02', 1, 1000.00),
(9000007, 'Part-02', 1, 3400.00),
(9000007, 'Tyre-02', 2, 2120.00),
(9000008, 'Lub-01', 1, 600.00),
(9000008, 'Part-01', 1, 900.00),
(9000009, 'Lub-03', 1, 1700.00),
(9000009, 'Part-02', 1, 3400.00),
(9000009, 'AirC-01', 1, 1000.00),
(9000009, 'Tyre-01', 1, 150.00),
(9000010, 'AirC-03', 1, 0.00),
(9000010, 'Part-02', 1, 0.00),
(9000011, 'Lub-01', 1, 600.00),
(9000011, 'Part-01', 1, 900.00),
(9000011, 'AirC-01', 1, 1000.00),
(9000012, 'Lub-03', 1, 1700.00),
(9000012, 'Part-02', 1, 3400.00),
(9000012, 'BA-01', 1, 400.00);

INSERT INTO Billing (FleetNo, PaymentType, PaymentDate, PaymentAmount)
VALUES
(9000001, 'Credit', '2015-10-10', 1500.00),
(9000002, 'Credit', '2015-11-05', 2500.00),
(9000003, 'Credit', '2015-11-17', 4800.00),
(9000004, 'Wty Credit', '2015-11-21', 0.00),
(9000005, 'Credit', '2015-11-25', 1700.00),
(9000006, 'Credit', '2015-12-14', 1500.00),
(9000007, 'Cash', '2015-12-02', 6520.00),
(9000008, 'Credit', '2016-01-04', 1500.00),
(9000009, 'Credit', '2016-01-15', 6250.00),
(9000010, 'Wty Credit', '2016-01-15', 0.00),
(9000011, 'Credit', '2016-01-17', 2500.00),
(9000012, 'Credit', '2016-02-26', 5500.00);
