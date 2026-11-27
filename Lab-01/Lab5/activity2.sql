SELECT d.DriverNo, d.DriverName, d.JoinedDate
FROM Driver d
JOIN Branch b ON d.BranchNo = b.BranchNo
WHERE b.BranchName = 'Kuala Terengganu';

SELECT fd.JobID, j.Description, fd.ChargeAmount
FROM FleetDetails fd, Job j
WHERE fd.JobID = j.JobID
AND fd.FleetNo = 9000003;

SELECT fd.JobID, j.Description, fd.ChargeAmount
FROM FleetDetails fd
INNER JOIN Job j ON fd.JobID = j.JobID
WHERE fd.FleetNo = 9000003;

SELECT d.DriverNo, d.DriverName, f.FleetNo, f.FleetStatus, v.PlateNumber
FROM Fleet f
JOIN Driver d ON f.DriverNo = d.DriverNo
JOIN Vehicle v ON f.VehicleNo = v.VehicleNo
WHERE f.FleetDate = '2016-01-15';

SELECT f.FleetNo, d.DriverName, fd.JobID
FROM Fleet f
JOIN Driver d ON f.DriverNo = d.DriverNo
JOIN Branch b ON d.BranchNo = b.BranchNo
JOIN FleetDetails fd ON f.FleetNo = fd.FleetNo
WHERE f.FleetType = '02'
AND b.BranchName = 'Besut';
