-- ============================================================
-- AIRPORT OPERATIONS & PASSENGER ANALYTICS
-- MySQL 8.0 | Synthetic practice dataset | Main airport: BOM
-- ============================================================

DROP DATABASE IF EXISTS airport_analytics;
CREATE DATABASE airport_analytics;
USE airport_analytics;

-- 1. Airport reference data
CREATE TABLE airports (
    airport_code CHAR(3) PRIMARY KEY,
    airport_name VARCHAR(100) NOT NULL,
    city VARCHAR(60) NOT NULL,
    country VARCHAR(60) NOT NULL
);

-- 2. Airlines
CREATE TABLE airlines (
    airline_id INT PRIMARY KEY,
    airline_name VARCHAR(100) NOT NULL,
    airline_code CHAR(2) NOT NULL UNIQUE
);

-- 3. Aircraft
CREATE TABLE aircraft (
    aircraft_id INT PRIMARY KEY,
    airline_id INT NOT NULL,
    aircraft_model VARCHAR(60) NOT NULL,
    seat_capacity INT NOT NULL,
    FOREIGN KEY (airline_id) REFERENCES airlines(airline_id)
);

-- 4. Airport terminals
CREATE TABLE terminals (
    terminal_id INT PRIMARY KEY,
    airport_code CHAR(3) NOT NULL,
    terminal_name VARCHAR(30) NOT NULL,
    FOREIGN KEY (airport_code) REFERENCES airports(airport_code)
);

-- 5. Gates
CREATE TABLE gates (
    gate_id INT PRIMARY KEY,
    terminal_id INT NOT NULL,
    gate_code VARCHAR(10) NOT NULL,
    gate_type VARCHAR(20) NOT NULL,
    FOREIGN KEY (terminal_id) REFERENCES terminals(terminal_id),
    UNIQUE (terminal_id, gate_code)
);

-- 6. Passengers
CREATE TABLE passengers (
    passenger_id INT PRIMARY KEY,
    first_name VARCHAR(50) NOT NULL,
    last_name VARCHAR(50) NOT NULL,
    gender VARCHAR(15),
    age INT,
    nationality VARCHAR(50)
);

-- 7. Flights
CREATE TABLE flights (
    flight_id INT PRIMARY KEY,
    flight_number VARCHAR(10) NOT NULL,
    airline_id INT NOT NULL,
    aircraft_id INT NOT NULL,
    origin_airport CHAR(3) NOT NULL,
    destination_airport CHAR(3) NOT NULL,
    terminal_id INT,
    gate_id INT,
    scheduled_departure DATETIME NOT NULL,
    actual_departure DATETIME,
    scheduled_arrival DATETIME NOT NULL,
    actual_arrival DATETIME,
    flight_status VARCHAR(20) NOT NULL,
    delay_reason VARCHAR(80),
    FOREIGN KEY (airline_id) REFERENCES airlines(airline_id),
    FOREIGN KEY (aircraft_id) REFERENCES aircraft(aircraft_id),
    FOREIGN KEY (origin_airport) REFERENCES airports(airport_code),
    FOREIGN KEY (destination_airport) REFERENCES airports(airport_code),
    FOREIGN KEY (terminal_id) REFERENCES terminals(terminal_id),
    FOREIGN KEY (gate_id) REFERENCES gates(gate_id)
);

-- 8. Bookings: one row represents one passenger's booking on one flight
CREATE TABLE bookings (
    booking_id INT PRIMARY KEY,
    passenger_id INT NOT NULL,
    flight_id INT NOT NULL,
    booking_date DATE NOT NULL,
    seat_number VARCHAR(5),
    travel_class VARCHAR(20) NOT NULL,
    ticket_fare DECIMAL(10,2) NOT NULL,
    booking_status VARCHAR(20) NOT NULL,
    checkin_status VARCHAR(20) NOT NULL,
    FOREIGN KEY (passenger_id) REFERENCES passengers(passenger_id),
    FOREIGN KEY (flight_id) REFERENCES flights(flight_id)
);

-- 9. Baggage records: a booking can have multiple baggage items
CREATE TABLE baggage (
    baggage_id INT PRIMARY KEY,
    booking_id INT NOT NULL,
    baggage_weight_kg DECIMAL(5,2) NOT NULL,
    baggage_status VARCHAR(25) NOT NULL,
    checkin_time DATETIME,
    loaded_time DATETIME,
    FOREIGN KEY (booking_id) REFERENCES bookings(booking_id)
);

-- --------------------------
-- Reference data
-- --------------------------
INSERT INTO airports VALUES
('BOM','Chhatrapati Shivaji Maharaj International Airport','Mumbai','India'),
('DEL','Indira Gandhi International Airport','Delhi','India'),
('BLR','Kempegowda International Airport','Bengaluru','India'),
('HYD','Rajiv Gandhi International Airport','Hyderabad','India'),
('MAA','Chennai International Airport','Chennai','India'),
('CCU','Netaji Subhas Chandra Bose International Airport','Kolkata','India'),
('PNQ','Pune Airport','Pune','India'),
('GOI','Manohar International Airport','Goa','India');

INSERT INTO airlines VALUES
(1,'IndiGo','6E'),
(2,'Air India','AI'),
(3,'Akasa Air','QP'),
(4,'Vistara','UK');

INSERT INTO aircraft VALUES
(101,1,'Airbus A320neo',186),
(102,1,'Airbus A321neo',232),
(103,2,'Airbus A320',180),
(104,2,'Boeing 787-8',256),
(105,3,'Boeing 737 MAX 8',189),
(106,4,'Airbus A321',188);

INSERT INTO terminals VALUES
(1,'BOM','Terminal 1'),
(2,'BOM','Terminal 2');

INSERT INTO gates VALUES
(11,1,'A01','Domestic'),
(12,1,'A02','Domestic'),
(13,1,'A03','Domestic'),
(14,1,'A04','Domestic'),
(21,2,'B01','Domestic'),
(22,2,'B02','Domestic'),
(23,2,'B03','International'),
(24,2,'B04','International');

INSERT INTO passengers VALUES
(1,'Aarav','Sharma','Male',28,'Indian'),
(2,'Diya','Patel','Female',34,'Indian'),
(3,'Vivaan','Deshmukh','Male',41,'Indian'),
(4,'Ananya','Rao','Female',23,'Indian'),
(5,'Ishaan','Mehta','Male',19,'Indian'),
(6,'Saanvi','Kulkarni','Female',31,'Indian'),
(7,'Aditya','Verma','Male',45,'Indian'),
(8,'Kiara','Nair','Female',27,'Indian'),
(9,'Reyansh','Joshi','Male',36,'Indian'),
(10,'Myra','Iyer','Female',29,'Indian'),
(11,'Arjun','Singh','Male',52,'Indian'),
(12,'Aadhya','Shah','Female',22,'Indian'),
(13,'Kabir','Khan','Male',33,'Indian'),
(14,'Sara','Thomas','Female',39,'Indian'),
(15,'Atharv','Pawar','Male',26,'Indian'),
(16,'Ira','Mishra','Female',30,'Indian'),
(17,'Rudra','Gupta','Male',48,'Indian'),
(18,'Pari','Chopra','Female',25,'Indian'),
(19,'Dhruv','Reddy','Male',37,'Indian'),
(20,'Navya','Bose','Female',21,'Indian'),
(21,'Ayaan','Malhotra','Male',44,'Indian'),
(22,'Tara','Saxena','Female',32,'Indian'),
(23,'Krish','Jain','Male',18,'Indian'),
(24,'Meera','Pillai','Female',56,'Indian'),
(25,'Yash','Bhat','Male',29,'Indian'),
(26,'Zara','Fernandes','Female',35,'Indian'),
(27,'Om','Kadam','Male',24,'Indian'),
(28,'Riya','Chavan','Female',42,'Indian'),
(29,'Neil','D Souza','Male',31,'Indian'),
(30,'Aisha','Ali','Female',27,'Indian');

-- Flights operate to/from BOM. Times are synthetic local airport times.
INSERT INTO flights VALUES
(2001,'6E201',1,101,'BOM','DEL',1,11,'2026-01-05 06:00:00','2026-01-05 06:12:00','2026-01-05 08:10:00','2026-01-05 08:18:00','Completed','Late aircraft arrival'),
(2002,'AI610',2,103,'BOM','BLR',2,21,'2026-01-05 07:00:00','2026-01-05 07:00:00','2026-01-05 08:45:00','2026-01-05 08:39:00','Completed',NULL),
(2003,'QP132',3,105,'BOM','HYD',1,12,'2026-01-05 08:15:00','2026-01-05 08:42:00','2026-01-05 09:55:00','2026-01-05 10:20:00','Completed','Weather'),
(2004,'UK845',4,106,'BOM','MAA',2,22,'2026-01-05 09:30:00',NULL,'2026-01-05 11:30:00',NULL,'Cancelled','Technical issue'),
(2005,'6E412',1,102,'DEL','BOM',1,13,'2026-01-05 10:00:00','2026-01-05 10:05:00','2026-01-05 12:15:00','2026-01-05 12:20:00','Completed',NULL),
(2006,'AI675',2,104,'BOM','CCU',2,23,'2026-01-05 11:00:00','2026-01-05 11:48:00','2026-01-05 13:45:00','2026-01-05 14:30:00','Completed','Air traffic control'),
(2007,'6E721',1,101,'BOM','GOI',1,14,'2026-01-05 12:30:00','2026-01-05 12:30:00','2026-01-05 13:45:00','2026-01-05 13:40:00','Completed',NULL),
(2008,'QP511',3,105,'BLR','BOM',2,24,'2026-01-05 13:00:00','2026-01-05 13:35:00','2026-01-05 14:40:00','2026-01-05 15:10:00','Completed','Weather'),
(2009,'AI820',2,103,'BOM','PNQ',1,11,'2026-01-05 14:00:00','2026-01-05 14:08:00','2026-01-05 15:00:00','2026-01-05 15:05:00','Completed','Late aircraft arrival'),
(2010,'6E990',1,102,'BOM','DEL',2,21,'2026-01-05 15:30:00','2026-01-05 16:20:00','2026-01-05 17:45:00','2026-01-05 18:25:00','Completed','Air traffic control'),
(2011,'UK231',4,106,'MAA','BOM',2,22,'2026-01-06 06:15:00','2026-01-06 06:15:00','2026-01-06 08:15:00','2026-01-06 08:10:00','Completed',NULL),
(2012,'6E105',1,101,'BOM','HYD',1,12,'2026-01-06 07:20:00','2026-01-06 07:20:00','2026-01-06 09:00:00','2026-01-06 09:02:00','Completed',NULL),
(2013,'AI445',2,104,'BOM','BLR',2,23,'2026-01-06 08:40:00','2026-01-06 09:25:00','2026-01-06 10:25:00','2026-01-06 11:05:00','Completed','Technical issue'),
(2014,'QP701',3,105,'BOM','GOI',1,13,'2026-01-06 09:50:00',NULL,'2026-01-06 11:10:00',NULL,'Cancelled','Weather'),
(2015,'6E332',1,102,'CCU','BOM',1,14,'2026-01-06 10:30:00','2026-01-06 10:30:00','2026-01-06 13:20:00','2026-01-06 13:18:00','Completed',NULL),
(2016,'AI711',2,103,'BOM','MAA',2,21,'2026-01-06 12:00:00','2026-01-06 12:18:00','2026-01-06 14:00:00','2026-01-06 14:12:00','Completed','Late aircraft arrival'),
(2017,'6E555',1,101,'BOM','PNQ',1,11,'2026-01-06 13:15:00','2026-01-06 13:15:00','2026-01-06 14:10:00','2026-01-06 14:05:00','Completed',NULL),
(2018,'QP822',3,105,'HYD','BOM',2,24,'2026-01-06 14:10:00','2026-01-06 14:55:00','2026-01-06 15:25:00','2026-01-06 16:05:00','Completed','Air traffic control'),
(2019,'UK450',4,106,'BOM','DEL',2,22,'2026-01-06 16:00:00','2026-01-06 16:00:00','2026-01-06 18:15:00','2026-01-06 18:10:00','Completed',NULL),
(2020,'6E610',1,102,'BOM','BLR',1,12,'2026-01-06 18:30:00','2026-01-06 19:05:00','2026-01-06 20:15:00','2026-01-06 20:48:00','Completed','Weather'),
(2021,'AI901',2,104,'BOM','CCU',2,23,'2026-01-07 06:00:00','2026-01-07 06:00:00','2026-01-07 08:45:00','2026-01-07 08:40:00','Completed',NULL),
(2022,'6E701',1,101,'DEL','BOM',1,13,'2026-01-07 07:30:00','2026-01-07 08:10:00','2026-01-07 09:45:00','2026-01-07 10:20:00','Completed','Weather'),
(2023,'QP330',3,105,'BOM','HYD',1,14,'2026-01-07 09:00:00','2026-01-07 09:00:00','2026-01-07 10:40:00','2026-01-07 10:35:00','Completed',NULL),
(2024,'AI222',2,103,'BOM','GOI',2,21,'2026-01-07 10:15:00',NULL,'2026-01-07 11:35:00',NULL,'Cancelled','Technical issue'),
(2025,'6E880',1,102,'BOM','MAA',1,11,'2026-01-07 11:45:00','2026-01-07 12:20:00','2026-01-07 13:45:00','2026-01-07 14:18:00','Completed','Late aircraft arrival'),
(2026,'UK990',4,106,'BLR','BOM',2,22,'2026-01-07 13:00:00','2026-01-07 13:00:00','2026-01-07 14:50:00','2026-01-07 14:55:00','Completed',NULL),
(2027,'6E440',1,101,'BOM','PNQ',1,12,'2026-01-07 15:00:00','2026-01-07 15:00:00','2026-01-07 15:55:00','2026-01-07 15:50:00','Completed',NULL),
(2028,'AI555',2,104,'BOM','DEL',2,23,'2026-01-07 17:00:00','2026-01-07 17:52:00','2026-01-07 19:15:00','2026-01-07 20:02:00','Completed','Air traffic control'),
(2029,'QP611',3,105,'GOI','BOM',1,13,'2026-01-08 08:00:00','2026-01-08 08:20:00','2026-01-08 09:20:00','2026-01-08 09:38:00','Completed','Weather'),
(2030,'6E777',1,102,'BOM','CCU',2,24,'2026-01-08 19:00:00','2026-01-08 19:00:00','2026-01-08 21:45:00','2026-01-08 21:40:00','Completed',NULL);

-- Booking rows: synthetic passenger / flight transactions.
INSERT INTO bookings VALUES
(3001,1,2001,'2025-12-20','12A','Economy',6200,'Confirmed','Checked-in'),
(3002,2,2001,'2025-12-22','12B','Economy',6200,'Confirmed','Checked-in'),
(3003,3,2001,'2025-12-25','2A','Business',18500,'Confirmed','Checked-in'),
(3004,4,2002,'2025-12-28','14C','Economy',5400,'Confirmed','Checked-in'),
(3005,5,2002,'2025-12-29','14D','Economy',5400,'Confirmed','No-show'),
(3006,6,2002,'2025-12-30','3A','Business',16000,'Confirmed','Checked-in'),
(3007,7,2003,'2025-12-18','18A','Economy',4800,'Confirmed','Checked-in'),
(3008,8,2003,'2025-12-19','18B','Economy',4800,'Confirmed','Checked-in'),
(3009,9,2003,'2025-12-20','4C','Business',14500,'Confirmed','Checked-in'),
(3010,10,2004,'2025-12-21',NULL,'Economy',5100,'Cancelled','Not-Applicable'),
(3011,11,2005,'2025-12-22','20A','Economy',6500,'Confirmed','Checked-in'),
(3012,12,2005,'2025-12-23','20B','Economy',6500,'Confirmed','Checked-in'),
(3013,13,2005,'2025-12-24','5A','Business',19000,'Confirmed','Checked-in'),
(3014,14,2006,'2025-12-25','8A','Business',22000,'Confirmed','Checked-in'),
(3015,15,2006,'2025-12-26','22C','Economy',7200,'Confirmed','Checked-in'),
(3016,16,2006,'2025-12-27','22D','Economy',7200,'Confirmed','Checked-in'),
(3017,17,2007,'2025-12-28','10A','Economy',3900,'Confirmed','Checked-in'),
(3018,18,2007,'2025-12-29','10B','Economy',3900,'Confirmed','Checked-in'),
(3019,19,2008,'2025-12-30','16A','Economy',5800,'Confirmed','Checked-in'),
(3020,20,2008,'2025-12-31','16B','Economy',5800,'Confirmed','Checked-in'),
(3021,21,2009,'2026-01-01','2B','Business',9000,'Confirmed','Checked-in'),
(3022,22,2009,'2026-01-02','11A','Economy',3200,'Confirmed','Checked-in'),
(3023,23,2010,'2026-01-02','19A','Economy',6800,'Confirmed','Checked-in'),
(3024,24,2010,'2026-01-03','19B','Economy',6800,'Confirmed','Checked-in'),
(3025,25,2010,'2026-01-03','1A','Business',21000,'Confirmed','Checked-in'),
(3026,26,2011,'2026-01-03','7A','Business',17500,'Confirmed','Checked-in'),
(3027,27,2011,'2026-01-04','21C','Economy',6100,'Confirmed','Checked-in'),
(3028,28,2012,'2026-01-04','15A','Economy',4700,'Confirmed','Checked-in'),
(3029,29,2012,'2026-01-04','15B','Economy',4700,'Confirmed','Checked-in'),
(3030,30,2012,'2026-01-04','6A','Business',13800,'Confirmed','Checked-in'),
(3031,1,2013,'2026-01-01','9A','Business',15500,'Confirmed','Checked-in'),
(3032,2,2013,'2026-01-02','17A','Economy',5200,'Confirmed','Checked-in'),
(3033,3,2013,'2026-01-03','17B','Economy',5200,'Confirmed','Checked-in'),
(3034,4,2014,'2026-01-04',NULL,'Economy',4300,'Cancelled','Not-Applicable'),
(3035,5,2015,'2026-01-04','13A','Economy',6900,'Confirmed','Checked-in'),
(3036,6,2015,'2026-01-04','13B','Economy',6900,'Confirmed','Checked-in'),
(3037,7,2016,'2026-01-04','4A','Business',12500,'Confirmed','Checked-in'),
(3038,8,2016,'2026-01-04','23C','Economy',4600,'Confirmed','Checked-in'),
(3039,9,2017,'2026-01-04','8B','Economy',3100,'Confirmed','Checked-in'),
(3040,10,2018,'2026-01-04','18C','Economy',5900,'Confirmed','Checked-in'),
(3041,11,2018,'2026-01-04','18D','Economy',5900,'Confirmed','No-show'),
(3042,12,2019,'2026-01-04','3B','Business',19500,'Confirmed','Checked-in'),
(3043,13,2019,'2026-01-04','12C','Economy',7100,'Confirmed','Checked-in'),
(3044,14,2020,'2026-01-04','20C','Economy',5300,'Confirmed','Checked-in'),
(3045,15,2020,'2026-01-04','20D','Economy',5300,'Confirmed','Checked-in'),
(3046,16,2021,'2026-01-04','5B','Business',20500,'Confirmed','Checked-in'),
(3047,17,2021,'2026-01-04','14A','Economy',7500,'Confirmed','Checked-in'),
(3048,18,2022,'2026-01-04','16C','Economy',6600,'Confirmed','Checked-in'),
(3049,19,2022,'2026-01-04','16D','Economy',6600,'Confirmed','Checked-in'),
(3050,20,2023,'2026-01-04','7B','Economy',4900,'Confirmed','Checked-in'),
(3051,21,2024,'2026-01-04',NULL,'Economy',4100,'Cancelled','Not-Applicable'),
(3052,22,2025,'2026-01-04','10C','Economy',5600,'Confirmed','Checked-in'),
(3053,23,2025,'2026-01-04','10D','Economy',5600,'Confirmed','Checked-in'),
(3054,24,2026,'2026-01-04','2C','Business',18000,'Confirmed','Checked-in'),
(3055,25,2026,'2026-01-04','11B','Economy',6200,'Confirmed','Checked-in'),
(3056,26,2027,'2026-01-04','21A','Economy',3300,'Confirmed','Checked-in'),
(3057,27,2028,'2026-01-04','6B','Business',22500,'Confirmed','Checked-in'),
(3058,28,2028,'2026-01-04','22A','Economy',7600,'Confirmed','Checked-in'),
(3059,29,2029,'2026-01-04','15C','Economy',5100,'Confirmed','Checked-in'),
(3060,30,2030,'2026-01-04','19C','Economy',7300,'Confirmed','Checked-in');

INSERT INTO baggage VALUES
(4001,3001,18.50,'Loaded','2026-01-05 04:40:00','2026-01-05 05:20:00'),
(4002,3002,22.00,'Loaded','2026-01-05 04:42:00','2026-01-05 05:28:00'),
(4003,3003,15.00,'Loaded','2026-01-05 04:45:00','2026-01-05 05:25:00'),
(4004,3004,19.20,'Loaded','2026-01-05 05:20:00','2026-01-05 06:15:00'),
(4005,3005,12.00,'Not Loaded','2026-01-05 05:25:00',NULL),
(4006,3006,24.50,'Loaded','2026-01-05 05:30:00','2026-01-05 06:20:00'),
(4007,3007,17.00,'Loaded','2026-01-05 06:30:00','2026-01-05 07:45:00'),
(4008,3008,20.00,'Delayed','2026-01-05 06:35:00','2026-01-05 08:05:00'),
(4009,3009,16.50,'Loaded','2026-01-05 06:40:00','2026-01-05 07:50:00'),
(4010,3011,21.00,'Loaded','2026-01-05 08:15:00','2026-01-05 09:15:00'),
(4011,3012,18.00,'Loaded','2026-01-05 08:20:00','2026-01-05 09:18:00'),
(4012,3013,25.00,'Loaded','2026-01-05 08:25:00','2026-01-05 09:22:00'),
(4013,3014,23.00,'Delayed','2026-01-05 09:35:00','2026-01-05 10:45:00'),
(4014,3015,14.00,'Loaded','2026-01-05 09:40:00','2026-01-05 10:30:00'),
(4015,3016,19.50,'Loaded','2026-01-05 09:45:00','2026-01-05 10:32:00'),
(4016,3017,13.00,'Loaded','2026-01-05 10:50:00','2026-01-05 11:40:00'),
(4017,3018,16.00,'Loaded','2026-01-05 10:55:00','2026-01-05 11:45:00'),
(4018,3019,20.50,'Delayed','2026-01-05 11:20:00','2026-01-05 12:35:00'),
(4019,3020,17.50,'Loaded','2026-01-05 11:25:00','2026-01-05 12:20:00'),
(4020,3021,11.00,'Loaded','2026-01-05 12:10:00','2026-01-05 13:00:00'),
(4021,3022,18.00,'Loaded','2026-01-05 12:15:00','2026-01-05 13:05:00'),
(4022,3023,22.50,'Loaded','2026-01-05 13:40:00','2026-01-05 14:35:00'),
(4023,3024,19.00,'Loaded','2026-01-05 13:45:00','2026-01-05 14:40:00'),
(4024,3025,15.00,'Loaded','2026-01-05 13:50:00','2026-01-05 14:45:00'),
(4025,3026,20.00,'Loaded','2026-01-06 04:30:00','2026-01-06 05:20:00'),
(4026,3027,16.50,'Loaded','2026-01-06 04:35:00','2026-01-06 05:25:00'),
(4027,3028,14.00,'Loaded','2026-01-06 05:35:00','2026-01-06 06:25:00'),
(4028,3029,17.00,'Loaded','2026-01-06 05:40:00','2026-01-06 06:30:00'),
(4029,3030,21.00,'Loaded','2026-01-06 05:45:00','2026-01-06 06:35:00'),
(4030,3031,18.00,'Loaded','2026-01-06 06:40:00','2026-01-06 07:30:00'),
(4031,3032,13.50,'Loaded','2026-01-06 06:45:00','2026-01-06 07:35:00'),
(4032,3033,19.00,'Loaded','2026-01-06 06:50:00','2026-01-06 07:40:00'),
(4033,3035,16.00,'Loaded','2026-01-06 08:20:00','2026-01-06 09:10:00'),
(4034,3036,18.50,'Loaded','2026-01-06 08:25:00','2026-01-06 09:15:00'),
(4035,3037,23.00,'Loaded','2026-01-06 09:50:00','2026-01-06 10:40:00'),
(4036,3038,15.50,'Loaded','2026-01-06 09:55:00','2026-01-06 10:45:00'),
(4037,3039,12.00,'Loaded','2026-01-06 11:05:00','2026-01-06 11:55:00'),
(4038,3040,20.00,'Delayed','2026-01-06 11:50:00','2026-01-06 13:05:00'),
(4039,3041,18.00,'Not Loaded','2026-01-06 11:55:00',NULL),
(4040,3042,22.00,'Loaded','2026-01-06 13:40:00','2026-01-06 14:30:00'),
(4041,3043,16.00,'Loaded','2026-01-06 13:45:00','2026-01-06 14:35:00'),
(4042,3044,19.50,'Loaded','2026-01-06 18:00:00','2026-01-06 18:55:00'),
(4043,3045,17.00,'Loaded','2026-01-06 18:05:00','2026-01-06 19:00:00'),
(4044,3046,24.00,'Loaded','2026-01-07 04:30:00','2026-01-07 05:20:00'),
(4045,3047,15.00,'Loaded','2026-01-07 04:35:00','2026-01-07 05:25:00'),
(4046,3048,18.00,'Delayed','2026-01-07 06:00:00','2026-01-07 07:20:00'),
(4047,3049,20.00,'Loaded','2026-01-07 06:05:00','2026-01-07 06:55:00'),
(4048,3050,14.00,'Loaded','2026-01-07 07:30:00','2026-01-07 08:20:00'),
(4049,3052,17.50,'Loaded','2026-01-07 10:15:00','2026-01-07 11:05:00'),
(4050,3053,16.50,'Loaded','2026-01-07 10:20:00','2026-01-07 11:10:00'),
(4051,3054,23.00,'Loaded','2026-01-07 11:30:00','2026-01-07 12:20:00'),
(4052,3055,18.00,'Loaded','2026-01-07 11:35:00','2026-01-07 12:25:00'),
(4053,3056,13.00,'Loaded','2026-01-07 13:50:00','2026-01-07 14:40:00'),
(4054,3057,25.00,'Delayed','2026-01-07 15:30:00','2026-01-07 16:45:00'),
(4055,3058,19.00,'Loaded','2026-01-07 15:35:00','2026-01-07 16:25:00'),
(4056,3059,16.00,'Loaded','2026-01-08 06:30:00','2026-01-08 07:20:00'),
(4057,3060,20.00,'Loaded','2026-01-08 17:30:00','2026-01-08 18:20:00');

-- --------------------------
-- Quick validation checks
-- --------------------------
SELECT 'airports' AS table_name, COUNT(*) AS row_count FROM airports
UNION ALL SELECT 'airlines', COUNT(*) FROM airlines
UNION ALL SELECT 'aircraft', COUNT(*) FROM aircraft
UNION ALL SELECT 'terminals', COUNT(*) FROM terminals
UNION ALL SELECT 'gates', COUNT(*) FROM gates
UNION ALL SELECT 'passengers', COUNT(*) FROM passengers
UNION ALL SELECT 'flights', COUNT(*) FROM flights
UNION ALL SELECT 'bookings', COUNT(*) FROM bookings
UNION ALL SELECT 'baggage', COUNT(*) FROM baggage;


-- End of setup script.
show tables;
select * from flights;

SELECT * FROM passengers;
SELECT * FROM flights;
SELECT * FROM bookings;
