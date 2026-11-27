SELECT j.JobID, j.Description, fd.FleetNo
FROM Job j
LEFT JOIN FleetDetails fd ON j.JobID = fd.JobID;

SELECT j.JobID, j.Description, fd.FleetNo
FROM FleetDetails fd
RIGHT JOIN Job j ON fd.JobID = j.JobID;

SELECT v.VehicleNo, v.PlateNumber, f.FleetNo
FROM Vehicle v
LEFT JOIN Fleet f ON v.VehicleNo = f.VehicleNo
                   AND f.FleetType = '02';

SELECT v.VehicleNo, v.PlateNumber, f.FleetNo
FROM Fleet f
RIGHT JOIN Vehicle v ON v.VehicleNo = f.VehicleNo
WHERE f.FleetType = '02' OR f.FleetType IS NULL;
