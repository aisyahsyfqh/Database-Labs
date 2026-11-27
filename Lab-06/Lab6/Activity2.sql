SELECT COUNT(*) AS TotalMalaysiaAirport
FROM airport
WHERE country = 'Malaysia';

SELECT COUNT(*) AS TotalAirAsiaFlight
FROM flight f
JOIN booking b ON f.flight_id = b.flight_id
JOIN airline a ON f.airline_id = a.airline_id
WHERE a.airline_name = 'AirAsia'
  AND f.departure_date BETWEEN '2016-06-05' AND '2016-08-15'
  AND b.booking_status = 'Confirmed';

SELECT 
    MAX(b.price) AS MaxPrice,
    MIN(b.price) AS MinPrice
FROM booking b
JOIN flight f ON b.flight_id = f.flight_id
JOIN airline a ON f.airline_id = a.airline_id
WHERE a.airline_name = 'Malaysia Airlines'
  AND b.booking_date BETWEEN '2016-04-01' AND '2016-09-15';

SELECT 
    ap.airport_code,
    ap.airport_name,
    COUNT(f.flight_id) AS NumberOfFlight,
    AVG(f.duration) AS AvgDuration
FROM airport ap
LEFT JOIN flight f ON ap.airport_code = f.origin_airport
GROUP BY ap.airport_code, ap.airport_name
ORDER BY ap.airport_name ASC;


SELECT 
    p.profile_id,
    p.profile_name,
    p.state,
    COUNT(b.booking_id) AS TotalBookings
FROM profile p
JOIN booking b ON p.profile_id = b.profile_id
GROUP BY p.profile_id, p.profile_name, p.state
HAVING COUNT(b.booking_id) > 1;
