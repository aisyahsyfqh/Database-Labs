CREATE TABLE lab8typeproperty (
  propertytype INT(2) PRIMARY KEY,
  propertydesc VARCHAR(70) NOT NULL
);

CREATE TABLE lab8property (
  propertyno INT(5) PRIMARY KEY,
  addr VARCHAR(70) NOT NULL,
  city VARCHAR(35) NOT NULL,
  postcode INT(5) NOT NULL,
  propertytype INT(2) NOT NULL,
  CONSTRAINT fk_property_type
    FOREIGN KEY (propertytype)
    REFERENCES lab8typeproperty(propertytype)
);

CREATE TABLE lab8renter (
  icno VARCHAR(30) PRIMARY KEY,
  rntname VARCHAR(50) NOT NULL,
  hpno VARCHAR(16) NOT NULL,
  email VARCHAR(30)
);

CREATE TABLE lab8termreference (
  termrefno VARCHAR(30) PRIMARY KEY,
  icno VARCHAR(30) NOT NULL,
  propertyno INT(5) NOT NULL,
  startdate DATE NOT NULL,
  enddate DATE NOT NULL,
  binclusive CHAR(1) NOT NULL
    CHECK (binclusive IN ('Y','N')),
  mthlyamount DECIMAL(9,2) NOT NULL,
  CONSTRAINT fk_term_renter
    FOREIGN KEY (icno)
    REFERENCES lab8renter(icno),
  CONSTRAINT fk_term_property
    FOREIGN KEY (propertyno)
    REFERENCES lab8property(propertyno)
);

CREATE TABLE lab8billing (
  billingno INT(6) PRIMARY KEY AUTO_INCREMENT,
  billingdate DATE NOT NULL,
  icno VARCHAR(30) NOT NULL,
  pymtmonth DATE NOT NULL,
  pymtyear YEAR NOT NULL,
  paidamount DECIMAL(9,2) NOT NULL,
  CONSTRAINT fk_billing_renter
    FOREIGN KEY (icno)
    REFERENCES lab8renter(icno)
) AUTO_INCREMENT = 100001;

INSERT INTO lab8typeproperty VALUES
(10, 'Apartment'),
(20, 'Terrace House'),
(30, 'Semi-D'),
(40, 'Bungalow'),
(50, 'Condominium');

INSERT INTO lab8property VALUES
(30001, 'No 10 Jalan Anggerik', 'Shah Alam', 40000, 10),
(30002, 'No 25 Jalan Melati', 'Klang', 41000, 20),
(30003, 'No 8 Jalan Kenanga', 'Shah Alam', 40100, 10),
(30004, 'No 12 Jalan Mawar', 'Kajang', 43000, 30),
(30005, 'No 99 Jalan Teratai', 'Shah Alam', 40200, 50);

INSERT INTO lab8renter VALUES
('900101-11-1234', 'Ali Ahmad', '012-5545050', 'ali@gmail.com'),
('880202-22-2345', 'Siti Aminah', '013-6677889', 'siti@gmail.com'),
('910303-33-3456', 'Farid Zainal', '014-9988776', 'farid@gmail.com'),
('920404-44-4567', 'Nur Aina', '016-1122334', 'aina@gmail.com'),
('930505-55-5678', 'Hakim Roslan', '017-4455667', 'hakim@gmail.com');

INSERT INTO lab8termreference VALUES
('TR001','900101-11-1234',30001,'2012-01-01','2013-01-01','Y',1200),
('TR002','880202-22-2345',30002,'2013-06-01','2014-06-01','N',900),
('TR003','910303-33-3456',30003,'2014-03-01','2015-03-01','Y',1500),
('TR004','920404-44-4567',30004,'2011-05-01','2012-05-01','N',800),
('TR005','930505-55-5678',30005,'2013-09-01','2014-09-01','Y',2000);

INSERT INTO lab8billing (billingdate, icno, pymtmonth, pymtyear, paidamount) VALUES
('2013-01-10','900101-11-1234','2013-01-01',2013,1200),
('2013-02-10','900101-11-1234','2013-02-01',2013,1200),
('2013-07-10','880202-22-2345','2013-07-01',2013,900),
('2013-08-10','880202-22-2345','2013-08-01',2013,900),
('2014-03-10','910303-33-3456','2014-03-01',2014,1500),
('2014-04-10','910303-33-3456','2014-04-01',2014,1500),
('2012-06-10','920404-44-4567','2012-06-01',2012,800),
('2012-07-10','920404-44-4567','2012-07-01',2012,800),
('2013-09-10','930505-55-5678','2013-09-01',2013,2000),
('2013-10-10','930505-55-5678','2013-10-01',2013,2000);

SELECT r.icno, r.rntname, t.propertyno, YEAR(t.startdate) AS Rental_Year
FROM lab8termreference t
JOIN lab8renter r ON t.icno = r.icno
JOIN lab8property p ON t.propertyno = p.propertyno
WHERE p.propertytype = 10;

SELECT b.billingno,
       DATE_FORMAT(b.billingdate,'%d-%m-%Y') AS BillingDate,
       r.rntname,
       MONTH(b.pymtmonth) AS PaymentMonth
FROM lab8billing b
JOIN lab8renter r ON b.icno = r.icno
JOIN lab8termreference t ON r.icno = t.icno
WHERE t.propertyno IN (30001,30005);

SELECT r.rntname,
       t.termrefno,
       REPLACE(r.hpno,'-','') AS HpNumber,
       t.mthlyamount
FROM lab8termreference t
JOIN lab8renter r ON t.icno = r.icno
JOIN lab8property p ON t.propertyno = p.propertyno
WHERE p.city = 'Shah Alam';

SELECT tp.propertydesc,
       p.addr,
       t.mthlyamount,
       CASE
         WHEN t.binclusive = 'Y'
         THEN 'Electricity & Water bill is inclusive'
         ELSE 'Electricity & Water bill not inclusive'
       END AS BillStatus
FROM lab8termreference t
JOIN lab8property p ON t.propertyno = p.propertyno
JOIN lab8typeproperty tp ON p.propertytype = tp.propertytype;

SELECT b.pymtyear,
       ROUND(AVG(b.paidamount),2) AS AvgPayment
FROM lab8billing b
JOIN lab8termreference t ON b.icno = t.icno
WHERE YEAR(t.startdate) BETWEEN 2012 AND 2014
GROUP BY b.pymtyear;

