SELECT 
  CONCAT(E.EmpNo, ' - ', E.EmpName) AS Employee_Details,
  (WA.WorkHour * J.RateHour) AS ChargeAmount
FROM Employee E
JOIN WorkAssignment WA ON E.EmpNo = WA.EmpNo
JOIN WorkOrder WO ON WA.WorkNo = WO.WorkNo
JOIN Job J ON E.JobID = J.JobID
WHERE WO.ProjectNo = 10002;

SELECT 
  E.EmpName,
  LEFT(J.JobDescription, 12) AS Roles
FROM Employee E
JOIN Job J ON E.JobID = J.JobID
WHERE E.EmpNo BETWEEN 101 AND 114;

SELECT 
  E.EmpNo,
  SUBSTRING(E.EmpName, 1, LOCATE(' ', E.EmpName) - 1) AS FirstName,
  WA.WorkHour
FROM Employee E
JOIN WorkAssignment WA ON E.EmpNo = WA.EmpNo
JOIN WorkOrder WO ON WA.WorkNo = WO.WorkNo
WHERE WA.WorkHour > 50
  AND WO.ProjectNo = 10006;
  
  SELECT 
  E.EmpName,
  FLOOR(SUM(WA.WorkHour * J.RateHour)) AS Amount_Accumulate
FROM Employee E
JOIN WorkAssignment WA ON E.EmpNo = WA.EmpNo
JOIN Job J ON E.JobID = J.JobID
WHERE J.JobDescription = 'System Developer'
GROUP BY E.EmpNo, E.EmpName;

SELECT 
  E.EmpName,
  J.JobDescription,
  COUNT(WA.WorkNo) AS Number_of_Service
FROM Employee E
JOIN Job J ON E.JobID = J.JobID
JOIN WorkAssignment WA ON E.EmpNo = WA.EmpNo
GROUP BY E.EmpNo, E.EmpName, J.JobDescription;

SELECT 
  P.ProjectNo,
  P.ProjectName,
  E.EmpName,
  DATE_FORMAT(WO.AssignDate, '%d-%m-%Y') AS AssignDate
FROM Project P
JOIN WorkOrder WO ON P.ProjectNo = WO.ProjectNo
JOIN WorkAssignment WA ON WO.WorkNo = WA.WorkNo
JOIN Employee E ON WA.EmpNo = E.EmpNo
WHERE P.ProjectNo = 10006;

