--All customers whose first name begins with "N"
SELECT * 
FROM Customer 
WHERE first_name LIKE 'N%';

--All drivers with more than 10 years of experience
SELECT first_name, last_name, years_of_experience 
FROM Driver 
WHERE years_of_experience > 10;

--All trips including names of drivers and customers
SELECT R.ride_id, R.date_time, D.first_name AS driver, C.first_name AS customer, R.fare
FROM Ride R
JOIN Driver D ON R.driver_id = D.driver_id
JOIN Customer C ON R.customer_id = C.customer_id;

--All taxis and their drivers
SELECT t.taxi_id, t.plate_number, d.first_name, d.last_name
FROM Taxi t
JOIN Driver d ON t.driver_id = d.driver_id;

--List of trips paid for with Bit including customer details
SELECT R.ride_id, C.first_name, C.last_name, R.fare
FROM Ride R
JOIN Customer C ON R.customer_id = C.customer_id
WHERE R.payment_id = (
  SELECT payment_id FROM PaymentMethod WHERE type = 'Bit'
);

--Total revenue per driver
SELECT driver_id, SUM(fare) AS total_income
FROM Ride
WHERE status = 'completed'
GROUP BY driver_id;

--Drivers who earned over 300 NIS
SELECT driver_id, SUM(fare) AS total_income
FROM Ride
WHERE status = 'completed'
GROUP BY driver_id
HAVING SUM(fare) > 300;

--List of all customers who traveled to Jerusalem
SELECT DISTINCT C.first_name, C.last_name
FROM Customer C
WHERE C.customer_id IN (
    SELECT customer_id FROM Ride WHERE origin = 'Jerusalem' OR destination = 'Jerusalem'
);

--Customers who made more than 1 trip
SELECT 
    c.customer_id,
    c.first_name,
    c.last_name,
    COUNT(r.ride_id) AS ride_count
FROM 
    Customer c
JOIN 
    Ride r ON c.customer_id = r.customer_id
GROUP BY 
    c.customer_id, c.first_name, c.last_name
HAVING 
    COUNT(r.ride_id) > 1;

--All customers who made trips with an above-average fare
SELECT * FROM Customer
WHERE customer_id IN (
    SELECT customer_id
    FROM Ride
    WHERE fare > (SELECT AVG(fare) FROM Ride)
);

--A query that modifies the database and activates a trigger – negative price
INSERT INTO Ride (date_time, origin, destination, fare, status, driver_id, customer_id, payment_id)
VALUES ('2025-07-09 10:00:00', 'Jerusalem', 'Tel Aviv', -50.00, 'pending', 904996091, 218633990, 1);
--This query will fail because of the trigger.

-- A query that changes data and activates a trigger: Trip cancellation
UPDATE Ride
SET status = 'canceled'
WHERE ride_id = 1;
--This query will fail because of the trigger.
