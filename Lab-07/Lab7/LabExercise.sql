CREATE TABLE lab7transactiontype (
    trxtype VARCHAR(5) PRIMARY KEY,
    trxdesc VARCHAR(50) NOT NULL
);
CREATE TABLE lab7supplier (
    supplierNo INT(4) PRIMARY KEY,
    supplierName VARCHAR(50) NOT NULL
);

CREATE TABLE lab7itemmaster (
    itemcode VARCHAR(35) PRIMARY KEY,
    itemdesc VARCHAR(60) NOT NULL,
    unit VARCHAR(15),
    stockonhand INT,
    stockonorder INT,
    stockblock INT
);

CREATE TABLE lab7productionorder (
    prodOrderNo INT(6) PRIMARY KEY,
    orderDate DATE,
    factoryID VARCHAR(10),
    productionLine INT,
    orderStatus VARCHAR(15)
        CHECK (orderStatus IN ('NEW', 'WIP', 'DELIVERED')),
    itemcode VARCHAR(35),
    quantity INT,
    createdby VARCHAR(30),
    FOREIGN KEY (itemcode) REFERENCES lab7itemmaster(itemcode)
);
CREATE TABLE lab7replenishmentorder (
    repOrderNo INT(6) PRIMARY KEY,
    orderDate DATE,
    supplierNo INT(4),
    deliveryDate DATE,
    itemcode VARCHAR(35),
    quantity INT,
    createdby VARCHAR(30),
    FOREIGN KEY (supplierNo) REFERENCES lab7supplier(supplierNo),
    FOREIGN KEY (itemcode) REFERENCES lab7itemmaster(itemcode)
);
CREATE TABLE lab7inventorytransaction (
    trxno INT(6) PRIMARY KEY,
    trxtype VARCHAR(5),
    trxrefno INT(6),
    trxdate DATE,
    itemcode VARCHAR(35),
    quantity INT,
    createdby VARCHAR(30),
    FOREIGN KEY (trxtype) REFERENCES lab7transactiontype(trxtype),
    FOREIGN KEY (itemcode) REFERENCES lab7itemmaster(itemcode)
);
INSERT INTO lab7transactiontype (trxtype, trxdesc) VALUES
('TRX1', 'Replenishment Order'),
('TRX2', 'Production Order'),
('TRX3', 'Stock Adjustment'),
('TRX4', 'Stock Issue'),
('TRX5', 'Stock Return');

INSERT INTO lab7supplier (supplierNo, supplierName) VALUES
(1000, 'Alpha Supplier'),
(1001, 'Beta Supplier'),
(1002, 'Gamma Supplier'),
(1003, 'Delta Supplier'),
(1004, 'Omega Supplier');

INSERT INTO lab7itemmaster 
(itemcode, itemdesc, unit, stockonhand, stockonorder, stockblock) VALUES
('EC100PV', 'Electric Capacitor', 'PCS', 500, 100, 20),
('EZ-02145', 'Motor Belt', 'PCS', 300, 50, 10),
('ITM300', 'Steel Bolt', 'PCS', 800, 200, 30),
('ITM400', 'Copper Wire', 'MTR', 1000, 300, 50),
('ITM500', 'Gear Assembly', 'PCS', 150, 40, 5);

INSERT INTO lab7productionorder
(prodOrderNo, orderDate, factoryID, productionLine, orderStatus, itemcode, quantity, createdby) VALUES
(300000, '2024-06-01', 'F001', 1, 'WIP', 'EC100PV', 120, 'admin'),
(300001, '2024-06-03', 'F002', 2, 'NEW', 'EC100PV', 80, 'admin'),
(300002, '2024-06-05', 'F001', 1, 'DELIVERED', 'EZ-02145', 60, 'admin'),
(300003, '2024-06-06', 'F003', 3, 'WIP', 'ITM300', 200, 'admin'),
(300004, '2024-06-08', 'F002', 2, 'NEW', 'ITM400', 150, 'admin');

INSERT INTO lab7replenishmentorder
(repOrderNo, orderDate, supplierNo, deliveryDate, itemcode, quantity, createdby) VALUES
(400000, '2024-06-01', 1000, '2024-06-05', 'EC100PV', 200, 'admin'),
(400001, '2024-06-02', 1001, '2024-06-06', 'EZ-02145', 120, 'admin'),
(400002, '2024-06-03', 1003, '2024-06-07', 'ITM300', 300, 'admin'),
(400003, '2024-06-04', 1002, '2024-06-08', 'ITM400', 250, 'admin'),
(400004, '2024-06-05', 1004, '2024-06-09', 'ITM500', 100, 'admin');

INSERT INTO lab7inventorytransaction
(trxno, trxtype, trxrefno, trxdate, itemcode, quantity, createdby) VALUES
(100000, 'TRX1', 400000, '2024-06-01', 'EC100PV', 200, 'admin'),
(100001, 'TRX1', 400001, '2024-06-02', 'EZ-02145', 120, 'admin'),
(100002, 'TRX2', 300000, '2024-06-01', 'EC100PV', 120, 'admin'),
(100003, 'TRX2', 300002, '2024-06-05', 'EZ-02145', 60, 'admin'),
(100004, 'TRX2', 300003, '2024-06-06', 'ITM300', 200, 'admin');

SELECT r.orderDate, r.itemcode, i.itemdesc, r.quantity
FROM lab7replenishmentorder r
JOIN lab7itemmaster i ON r.itemcode = i.itemcode
WHERE r.quantity >
      (SELECT AVG(p.quantity)
       FROM lab7productionorder p
       WHERE p.itemcode = 'EC100PV')
ORDER BY r.orderDate DESC;

SELECT trxno, trxdate, trxrefno
FROM lab7inventorytransaction
WHERE trxrefno NOT IN
      (SELECT repOrderNo
       FROM lab7replenishmentorder
       WHERE supplierNo = 1003);


SELECT p.prodOrderNo, p.orderDate, i.itemdesc,
       p.factoryID, p.orderStatus, p.quantity
FROM lab7productionorder p
JOIN lab7itemmaster i ON p.itemcode = i.itemcode
WHERE p.orderDate =
      (SELECT r.orderDate
       FROM lab7replenishmentorder r
       WHERE r.quantity =
             (SELECT MAX(quantity)
              FROM lab7replenishmentorder));

SELECT r.repOrderNo, r.orderDate, r.itemcode, i.itemdesc
FROM lab7replenishmentorder r
JOIN lab7itemmaster i ON r.itemcode = i.itemcode
WHERE r.quantity >
      (SELECT AVG(quantity)
       FROM lab7replenishmentorder
       WHERE itemcode = 'EZ-02145')
AND EXISTS
      (SELECT 1
       FROM lab7inventorytransaction t
       WHERE t.trxrefno = r.repOrderNo
       AND t.trxtype = 'TRX1');
       
SELECT trxno, trxdate, itemcode, quantity
FROM lab7inventorytransaction t
WHERE NOT EXISTS
      (SELECT 1
       FROM lab7replenishmentorder r
       WHERE r.itemcode = t.itemcode);






SELECT t.trxno, t.trxdate, t.itemcode, t.quantity
FROM lab7inventorytransaction t
WHERE NOT EXISTS (
    SELECT 1
    FROM lab7replenishmentorder r
    WHERE r.itemcode = t.itemcode
);
