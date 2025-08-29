CREATE TABLE Driver (
    driver_id INT PRIMARY KEY,
    first_name VARCHAR(50),
    last_name VARCHAR(50),
    phone_number VARCHAR(20),
    license_number VARCHAR(20),
    years_of_experience INT
);


CREATE TABLE Taxi (
    taxi_id INT GENERATED ALWAYS AS IDENTITY (START WITH 1) PRIMARY KEY,
    plate_number VARCHAR(20),
    model VARCHAR(50),
    year INT,
    driver_id INT UNIQUE,
    FOREIGN KEY (driver_id) REFERENCES Driver(driver_id)
);

CREATE TABLE Customer (
    customer_id INT PRIMARY KEY,
    first_name VARCHAR(50),
    last_name VARCHAR(50),
    phone_number VARCHAR(20),
    email VARCHAR(100)
);

CREATE TABLE PaymentMethod (
    payment_id INT PRIMARY KEY,
    type VARCHAR(30)
);


CREATE TABLE Ride (
    ride_id INT GENERATED ALWAYS AS IDENTITY (START WITH 1) PRIMARY KEY,
    date_time TIMESTAMP NOT NULL,
    origin VARCHAR(100) NOT NULL,
    destination VARCHAR(100) NOT NULL,
    fare DECIMAL(6,2) NOT NULL,
    status VARCHAR(20) CHECK (status IN ('completed', 'canceled', 'pending')) NOT NULL,
    driver_id INT NOT NULL,
    customer_id INT NOT NULL,
    payment_id INT NOT NULL,
    FOREIGN KEY (driver_id) REFERENCES Driver(driver_id),
    FOREIGN KEY (customer_id) REFERENCES Customer(customer_id),
    FOREIGN KEY (payment_id) REFERENCES PaymentMethod(payment_id)
);

CREATE TABLE CustomerPaymentMethod (
    customer_id INT,
    payment_id INT,
    PRIMARY KEY (customer_id, payment_id),
    FOREIGN KEY (customer_id) REFERENCES Customer(customer_id),
    FOREIGN KEY (payment_id) REFERENCES PaymentMethod(payment_id)
);

select * from Driver;
select * from Taxi;
select * from Customer;
select * from Ride;
select * from PaymentMethod;
select * from CustomerPaymentMethod;

INSERT INTO Driver (driver_id, first_name, last_name, phone_number, license_number, years_of_experience) VALUES
(904996091, 'Daniel', 'Frider', '059-6045681', 'L392970', 8),
(322229544, 'Bar', 'Ross', '059-6045681', 'L392970', 9),
(763861262, 'Michal', 'Refaeli', '059-6045681', 'L392970', 12),
(536035468, 'Hezi', 'Dhari', '059-6045681', 'L392970', 4),
(839374611, 'Tom', 'Hazan', '059-6045681', 'L392970', 5),
(745587623, 'Avi', 'Levi', '052-5359181', 'L806750', 21),
(183975944, 'Moshe', 'Cohen', '051-6493308', 'L700771', 29),
(725198370, 'Jordan', 'kaz', '052-1452650', 'L531513', 14),
(486238436, 'Roni', 'Shlomo', '051-2732210', 'L231152', 11),
(947813600, 'Aviv', 'Nimrod', '057-8539693', 'L531994', 7),
(403824119, 'Adi', 'Chaney', '053-6316766', 'L755751', 30),
(575435669, 'Idan', 'Shamir', '055-6515361', 'L548131', 3),
(153559050, 'Aviel', 'Adika', '058-9256295', 'L524603', 3),
(969797948, 'Yuval', 'Stewart', '053-5070863', 'L136802', 7),
(803346287, 'Tomer', 'dan', '051-2405116', 'L299583', 9),
(247851241, 'Ilan', 'Burton', '054-6118115', 'L823779', 9),
(768692245, 'Oded', 'Paz', '052-2974626', 'L124478', 9),
(503675103, 'Kobi', 'Yosef', '053-4685377', 'L701810', 8),
(703963283, 'Zion', 'Bruch', '050-1217769', 'L937884', 21),
(526613821, 'Udi', 'Kagan', '059-6045681', 'L392970', 5);


INSERT INTO Taxi (plate_number, model, year, driver_id) VALUES
('KTU 221', 'Skoda Octavia', 2018, 904996091),
('20Z L88', 'Skoda Octavia', 2021, 322229544),
('7CM 950', 'Toyota Prius', 2015, 763861262),
('OW 7977', 'Hyundai Ioniq', 2017, 536035468),
('65F L88', 'Hyundai Ioniq', 2019, 839374611),
('291JWI', 'Skoda Octavia', 2017, 745587623),
('393 IWH', 'Kia Niro', 2023, 183975944),
('9AZU442', 'Skoda Octavia', 2017, 725198370),
('UKT 724', 'Hyundai Ioniq', 2021, 486238436),
('NFF 612', 'Toyota Prius', 2017, 947813600),
('3NL 190', 'Skoda Octavia', 2020, 403824119),
('GNF 211', 'Hyundai Ioniq', 2016, 575435669),
('AZU 567', 'Toyota Prius', 2023, 153559050),
('YYX 0217', 'Hyundai Ioniq', 2021, 969797948),
('KAC 911', 'Hyundai Ioniq', 2017, 803346287),
('1IU4003', 'Toyota Prius', 2016, 247851241),
('0Q QW208', 'Kia Niro', 2015, 768692245),
('JEN4161', 'Kia Niro', 2021, 503675103),
('3H G1428', 'Skoda Octavia', 2023, 703963283),
('770 EUC', 'Toyota Prius', 2017, 526613821);

INSERT INTO Customer (customer_id, first_name, last_name, phone_number, email) VALUES
(218633990, 'Nadav', 'Shemo', '055-1212614', 'nadav.azoulay@example.com'),
(579228693, 'Shani', 'Almog', '051-2564686', 'gal.almog@example.com'),
(191457830, 'Dana', 'gidon', '051-6050092', 'dana.segal@example.com'),
(730174269, 'Lior', 'Hen', '053-4684880', 'lior.benari@example.com'),
(836990782, 'Or', 'Azoulay', '050-3626688', 'or.azoulay@example.com'),
(134528611, 'Gidi', 'Gov', '052-6236057', 'lior.azoulay@example.com'),
(974623802, 'Hadar', 'Malka', '054-2832451', 'noa.moyal@example.com'),
(563901824, 'Tal', 'Morad', '053-5023239', 'tal.malka@example.com'),
(240619187, 'Shira', 'Avraham', '051-6056964', 'shira.avraham@example.com'),
(675918042, 'Noam', 'Hemo', '056-3339990', 'noa.azoulay@example.com'),
(408611325, 'Gal', 'Peretz', '057-1054382', 'gal.peretz@example.com'),
(193884205, 'Naama', 'Drori', '054-7795916', 'noa.avraham@example.com'),
(895211647, 'Shira', 'Segal', '053-7115153', 'gal.segal@example.com'),
(321798654, 'Tamar', 'Levi', '052-2655534', 'tamar.segal@example.com'),
(562317890, 'Leo', 'Vered', '050-7500512', 'lior.segal@example.com'),
(148290376, 'Maya', 'Ben Ari', '051-2117524', 'tal.peretz@example.com'),
(914827360, 'Gali', 'Amrani', '053-1168148', 'tamar.peretz@example.com'),
(733169208, 'Noa', 'Kirel', '058-6717943', 'or.malka@example.com'),
(307254891, 'Lior', 'Sharabi', '054-5932703', 'lior.sharabi@example.com'),
(892175460, 'Moria', 'Yarkoni', '050-1691842', 'tamar.malka@example.com');

INSERT INTO PaymentMethod (payment_id, type) VALUES
(1, 'Credit Card'),
(2, 'Cash'),
(3, 'Bit');


INSERT INTO CustomerPaymentMethod (customer_id, payment_id) VALUES
(218633990, 1), 
(579228693, 2),  
(191457830, 3),  
(730174269, 1),  
(836990782, 1),  
(134528611, 2),  
(974623802, 3),  
(563901824, 1),  
(240619187, 2), 
(675918042, 3),  
(408611325, 1),  
(193884205, 2),  
(895211647, 1),  
(321798654, 3),  
(562317890, 2),  
(148290376, 1),  
(914827360, 2),  
(733169208, 3),  
(307254891, 1),  
(892175460, 2);  


INSERT INTO Ride (date_time, origin, destination, fare, status, driver_id, customer_id, payment_id) VALUES
('2025-07-01 08:30:00', 'Tel Aviv', 'Jerusalem', 135.00, 'completed', 904996091, 218633990, 1),
('2025-07-01 09:45:00', 'Haifa', 'Tel Aviv', 180.50, 'completed', 322229544, 579228693, 2),
('2025-07-02 10:00:00', 'Ramat Gan', 'Petah Tikva', 52.20, 'canceled', 763861262, 191457830, 3),
('2025-07-02 11:15:00', 'Beer Sheva', 'Ashkelon', 90.00, 'completed', 536035468, 730174269, 1),
('2025-07-03 12:00:00', 'Holon', 'Bat Yam', 45.30, 'completed', 839374611, 836990782, 2),
('2025-07-03 13:45:00', 'Eilat', 'Mitzpe Ramon', 220.75, 'pending', 745587623, 134528611, 3),
('2025-07-04 14:20:00', 'Ra’anana', 'Herzliya', 38.60, 'completed', 183975944, 974623802, 1),
('2025-07-05 15:50:00', 'Ashdod', 'Rehovot', 67.00, 'completed', 725198370, 563901824, 2),
('2025-07-06 17:00:00', 'Netanya', 'Kfar Saba', 80.00, 'canceled', 486238436, 240619187, 3),
('2025-07-07 18:10:00', 'Tel Aviv', 'Ben Gurion Airport', 95.00, 'completed', 947813600, 675918042, 1),
('2025-07-08 08:00:00', 'Tel Aviv', 'Ramat Gan', 40.00, 'completed', 403824119, 408611325, 2),
('2025-07-08 09:30:00', 'Petah Tikva', 'Holon', 55.50, 'pending', 575435669, 193884205, 3),
('2025-07-08 11:00:00', 'Jerusalem', 'Modiin', 72.00, 'completed', 153559050, 895211647, 1),
('2025-07-08 12:30:00', 'Haifa', 'Zichron Yaakov', 95.90, 'completed', 969797948, 321798654, 2),
('2025-07-08 14:15:00', 'Netanya', 'Tel Aviv', 88.40, 'completed', 803346287, 562317890, 3),
('2025-07-08 15:45:00', 'Ashkelon', 'Sderot', 38.20, 'canceled', 247851241, 148290376, 1),
('2025-07-08 17:00:00', 'Beer Sheva', 'Dimona', 62.30, 'completed', 768692245, 914827360, 2),
('2025-07-08 18:30:00', 'Rishon Lezion', 'Bat Yam', 50.00, 'completed', 503675103, 733169208, 3),
('2025-07-08 19:45:00', 'Yavne', 'Ashdod', 60.10, 'pending', 703963283, 307254891, 1),
('2025-07-08 21:00:00', 'Herzliya', 'Ramat Hasharon', 35.00, 'completed', 526613821, 892175460, 2);
INSERT INTO Ride (date_time, origin, destination, fare, status, driver_id, customer_id, payment_id)
VALUES 
('2025-07-09 21:15:00', 'Yavne', 'Tel Aviv', 109.10, 'completed', 703963283, 307254891, 1),
('2025-07-09 21:40:00', 'Herzliya', 'Hod Hasharon', 55.00, 'completed', 526613821, 892175460, 2);

--Change driver_id after trip ended
CREATE OR REPLACE FUNCTION prevent_driver_change_if_completed()
RETURNS TRIGGER AS $$
BEGIN
    IF OLD.status = 'completed' AND NEW.driver_id <> OLD.driver_id THEN
        RAISE EXCEPTION 'Cannot change driver for a completed ride.';
    END IF;
    RETURN NEW;
END;
$$ LANGUAGE plpgsql;

CREATE TRIGGER trg_prevent_driver_change_if_completed
BEFORE UPDATE ON Ride
FOR EACH ROW
EXECUTE FUNCTION prevent_driver_change_if_completed();

--Deleting PaymentMethod will result in deletion from CustomerPaymentMethod.
CREATE OR REPLACE FUNCTION delete_customer_payment_links()
RETURNS TRIGGER AS $$
BEGIN
    DELETE FROM CustomerPaymentMethod
    WHERE payment_id = OLD.payment_id;
    RETURN OLD;
END;
$$ LANGUAGE plpgsql;

CREATE TRIGGER trg_delete_payment_links
AFTER DELETE ON PaymentMethod
FOR EACH ROW
EXECUTE FUNCTION delete_customer_payment_links();

--Preventing a trip from being entered with a negative price
CREATE OR REPLACE FUNCTION prevent_negative_fare()
RETURNS TRIGGER AS $$
BEGIN
    IF NEW.fare < 0 THEN
        RAISE EXCEPTION 'Fare cannot be negative';
    END IF;
    RETURN NEW;
END;
$$ LANGUAGE plpgsql;

CREATE TRIGGER trg_prevent_negative_fare
BEFORE INSERT ON Ride
FOR EACH ROW
EXECUTE FUNCTION prevent_negative_fare();


--Preventing travel from being scheduled too far in the future (more than 30 days in advance)
CREATE OR REPLACE FUNCTION limit_future_rides()
RETURNS TRIGGER AS $$
BEGIN
    IF NEW.date_time > NOW() + INTERVAL '30 days' THEN
        RAISE EXCEPTION 'Ride date too far in the future';
    END IF;
    RETURN NEW;
END;
$$ LANGUAGE plpgsql;

CREATE TRIGGER trg_limit_future_rides
BEFORE INSERT ON Ride
FOR EACH ROW
EXECUTE FUNCTION limit_future_rides();

--Preventing status change to 'cancelled'
CREATE OR REPLACE FUNCTION prevent_cancellation()
RETURNS TRIGGER AS $$
BEGIN
    IF NEW.status = 'canceled' AND OLD.status IS DISTINCT FROM 'canceled' THEN
        RAISE EXCEPTION 'You are not allowed to cancel a ride';
    END IF;
    RETURN NEW;
END;
$$ LANGUAGE plpgsql;

CREATE TRIGGER trg_prevent_cancellation
BEFORE UPDATE ON Ride
FOR EACH ROW
EXECUTE FUNCTION prevent_cancellation();



