CREATE TABLE itemcategory (
    iccode INT AUTO_INCREMENT PRIMARY KEY,
    icdescription VARCHAR(100)
) AUTO_INCREMENT=101;

CREATE TABLE item (
    itmcode VARCHAR(15) PRIMARY KEY,
    itmdesc VARCHAR(100),
    iccode INT,
    avgmthlyusage DECIMAL(10,2),
    reorderlevel DECIMAL(10,2),
    reorderqty DECIMAL(10,2),
    FOREIGN KEY (iccode) REFERENCES itemcategory(iccode)
);
CREATE TABLE supplier (
    suppid INT AUTO_INCREMENT PRIMARY KEY,
    suppname VARCHAR(100),
    suppemail VARCHAR(50),
    suppofficeno VARCHAR(20),
    supphpno VARCHAR(20)
) AUTO_INCREMENT=300001;

CREATE TABLE supplieraddress (
    suppaddid INT AUTO_INCREMENT PRIMARY KEY,
    suppid INT,
    addr1 VARCHAR(100),
    city VARCHAR(50),
    postcode VARCHAR(10),
    state VARCHAR(50),
    FOREIGN KEY (suppid) REFERENCES supplier(suppid)
) AUTO_INCREMENT=2001;
CREATE TABLE itemstock (
    itmcode VARCHAR(15),
    stkcountdate DATE,
    qtystock DECIMAL(10,2),
    stkcountstatus ENUM('Opened','Closed'),
    PRIMARY KEY (itmcode, stkcountdate),
    FOREIGN KEY (itmcode) REFERENCES item(itmcode)
);
CREATE TABLE itemsupplier (
    itmcode VARCHAR(15),
    suppid INT,
    totqtysupptodate DECIMAL(10,2),
    firstdatesupply DATE,
    lastdatesupply DATE,
    stdprice DECIMAL(10,2),
    discount DECIMAL(10,2),
    minorderqty DECIMAL(10,2),
    maxorderqty DECIMAL(10,2),
    PRIMARY KEY (itmcode, suppid),
    FOREIGN KEY (itmcode) REFERENCES item(itmcode),
    FOREIGN KEY (suppid) REFERENCES supplier(suppid)
);
INSERT INTO itemcategory (icdescription) VALUES
('Groceries'),
('Home Appliances'),
('Beverages'),
('Health & Beauty'),
('Stationery');

INSERT INTO supplier (suppname, suppemail, suppofficeno, supphpno) VALUES
('Global Supply Sdn Bhd', 'global@gmail.com', '09-1234567', '0138899988'),
('BestMart Distributor', 'bestmart@gmail.com', '03-8877665', '0145556622'),
('SuperTrade Logistics', 'supertrade@gmail.com', '03-6677889', '0198877664'),
('MegaSupplier Sdn Bhd', 'mega@gmail.com', '04-5566778', '0182233445'),
('Alpha Wholesales', 'alpha@gmail.com', '03-7788990', '0174455667');

INSERT INTO supplieraddress (suppid, addr1, city, postcode, state) VALUES
(300001, 'Lot 2, Jalan Kenanga', 'Kuala Terengganu', '21000', 'Terengganu'),
(300002, 'No 10, Jalan Bukit', 'Shah Alam', '40100', 'Selangor'),
(300003, 'No 20, Jalan Mawar', 'Johor Bahru', '80000', 'Johor'),
(300004, 'No 55, Jalan Sentosa', 'Ipoh', '30000', 'Perak'),
(300005, 'No 8, Jalan Bunga Raya', 'Kota Bharu', '15000', 'Kelantan');

INSERT INTO item VALUES
('G001', 'Gas Stove Single Burner', 102, 10.00, 5.00, 20.00),
('G002', 'Gas Stove Double Burner', 102, 12.00, 6.00, 18.00),
('G003', 'Grocery Bag Large', 101, 200.00, 50.00, 300.00),
('G004', 'Green Tea Pack', 103, 50.00, 20.00, 100.00),
('G005', 'Garlic Paste Bottle', 101, 70.00, 25.00, 80.00),
('H001', 'Hand Blender', 102, 15.00, 5.00, 20.00),
('H002', 'Hair Dryer Compact', 104, 8.00, 3.00, 10.00),
('S001', 'Stapler Set', 105, 30.00, 10.00, 20.00),
('B001', 'Black Tea Box', 103, 40.00, 15.00, 30.00),
('H003', 'Home Kettle Electric', 102, 12.00, 4.00, 15.00);

INSERT INTO itemstock VALUES
('G001', '2025-01-10', 35.00, 'Closed'),
('G002', '2025-01-11', 22.00, 'Closed'),
('G003', '2025-01-12', 150.00, 'Opened'),
('G004', '2025-01-13', 80.00, 'Closed'),
('G005', '2025-01-15', 60.00, 'Closed'),
('H001', '2025-01-10', 20.00, 'Closed'),
('H002', '2025-01-10', 12.00, 'Opened'),
('S001', '2025-01-12', 55.00, 'Closed'),
('B001', '2025-01-12', 40.00, 'Closed'),
('H003', '2025-01-15', 18.00, 'Closed');

INSERT INTO itemsupplier VALUES
('G001', 300001, 500.00, '2024-05-01', '2025-01-10', 45.00, 5.00, 10.00, 100.00),
('G002', 300001, 300.00, '2024-05-02', '2025-01-11', 55.00, 2.00, 10.00, 80.00),
('G003', 300002, 800.00, '2024-06-01', '2025-01-12', 2.00, 0.00, 50.00, 500.00),
('G004', 300002, 700.00, '2024-06-03', '2025-01-13', 6.00, 1.00, 20.00, 200.00),
('G005', 300002, 600.00, '2024-06-05', '2025-01-15', 3.00, 1.00, 20.00, 150.00),
('H001', 300003, 400.00, '2024-07-10', '2025-01-10', 30.00, 5.00, 10.00, 100.00),
('H002', 300004, 250.00, '2024-07-12', '2025-01-10', 25.00, 3.00, 5.00, 80.00),
('S001', 300005, 900.00, '2024-08-01', '2025-01-12', 1.00, 0.00, 10.00, 200.00),
('B001', 300005, 700.00, '2024-08-03', '2025-01-12', 4.00, 1.00, 10.00, 150.00),
('H003', 300005, 350.00, '2024-08-05', '2025-01-15', 28.00, 1.00, 10.00, 100.00);

SELECT i.itmcode, i.itmdesc, s.stkcountdate, s.qtystock
FROM item i
JOIN itemstock s ON i.itmcode = s.itmcode
WHERE i.itmcode LIKE 'G%';

SELECT s.suppname, a.addr1, a.city, a.postcode, a.state
FROM supplier s
JOIN supplieraddress a ON s.suppid = a.suppid
WHERE s.suppid = 300001;

SELECT sup.suppid, sup.suppname, it.itmcode, it.itmdesc, isp.lastdatesupply
FROM item it
RIGHT JOIN itemsupplier isp ON it.itmcode = isp.itmcode
JOIN supplier sup ON isp.suppid = sup.suppid;

SELECT ic.iccode, ic.icdescription, i.itmcode, i.itmdesc, i.reorderqty
FROM itemcategory ic
LEFT JOIN item i ON ic.iccode = i.iccode;

SELECT supplier.suppid, supplier.suppname, item.itmcode, item.itmdesc, itemsupplier.lastdatesupply
FROM itemsupplier
JOIN supplier USING (suppid)
JOIN item USING (itmcode)
WHERE suppid = 300005;

SELECT 
    i.itmcode AS ProductCode,
    i.itmdesc AS ProductName,
    s.qtystock AS StockOnHand
FROM item i
JOIN itemcategory ic ON i.iccode = ic.iccode
JOIN itemstock s ON i.itmcode = s.itmcode
WHERE ic.icdescription = 'Home Appliances';

SELECT sa.suppaddid, sa.suppid, sa.addr1, sa.state
FROM supplieraddress sa
JOIN supplieraddress sb 
    ON sa.state = sb.state 
    AND sa.suppaddid <> sb.suppaddid
ORDER BY sa.state, sa.suppid;
