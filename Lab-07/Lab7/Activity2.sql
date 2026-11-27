SELECT c.CustomerName, o.OrderNo, SUM(od.Amount) AS OrderAmount
FROM Customer c
JOIN Orders o ON c.CustomerCode = o.CustomerCode
JOIN Order_Detail od ON o.OrderNo = od.OrderNo
GROUP BY c.CustomerName, o.OrderNo
HAVING SUM(od.Amount) >
      (SELECT AVG(Amount) FROM Order_Detail)
ORDER BY c.CustomerName;

SELECT od.OrderNo, od.ItemCode, i.ItemDescription, od.Amount
FROM Order_Detail od
JOIN Item i ON od.ItemCode = i.ItemCode
WHERE od.OrderNo IN
      (SELECT OrderNo
       FROM Orders
       WHERE CustomerCode = 'CS30120');
       
       SELECT CustomerCode, CustomerName
FROM Customer
WHERE CustomerCode NOT IN
      (SELECT o.CustomerCode
       FROM Orders o
       JOIN Order_Detail od ON o.OrderNo = od.OrderNo
       WHERE od.ItemCode = 'Nike-101')
ORDER BY CustomerCode;

SELECT o.OrderNo, o.OrderDate, o.CustomerCode,
       SUM(od.Amount) AS TotalSales
FROM Orders o
JOIN Order_Detail od ON o.OrderNo = od.OrderNo
WHERE o.OrderType = 'Company Order'
GROUP BY o.OrderNo, o.OrderDate, o.CustomerCode
HAVING SUM(od.Amount) >
       ALL (SELECT od2.Amount
            FROM Orders o2
            JOIN Order_Detail od2 ON o2.OrderNo = od2.OrderNo
            WHERE o2.CustomerCode = 'CS21578');
            
            SELECT DISTINCT s.SalesmanID, s.SalesmanName
FROM Salesman s
JOIN Customer c ON s.SalesmanID = c.SalesmanID
JOIN Orders o ON c.CustomerCode = o.CustomerCode
WHERE o.DeliveryDate <
      ANY (SELECT DeliveryDate
           FROM Orders
           WHERE CustomerCode = 'CS30287');

SELECT ItemCode, ItemDescription
FROM Item
WHERE ItemCode NOT IN
      (SELECT od.ItemCode
       FROM Orders o
       JOIN Order_Detail od ON o.OrderNo = od.OrderNo
       WHERE o.CustomerCode IN ('CS21578', 'CS30120'));


