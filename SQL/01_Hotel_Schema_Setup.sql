CREATE TABLE users (
    user_id VARCHAR(50),
    name VARCHAR(100),
    phone_number VARCHAR(20),
    mail_id VARCHAR(100),
    billing_address TEXT
);

CREATE TABLE bookings (
    booking_id VARCHAR(50),
    booking_date DATETIME,
    room_no VARCHAR(50),
    user_id VARCHAR(50)
);

CREATE TABLE items (
    item_id VARCHAR(50),
    item_name VARCHAR(100),
    item_rate DECIMAL(10,2)
);

CREATE TABLE booking_commercials (
    id VARCHAR(50),
    booking_id VARCHAR(50),
    bill_id VARCHAR(50),
    bill_date DATETIME,
    item_id VARCHAR(50),
    item_quantity DECIMAL(10,2)
);

---- Insert Sample Data

INSERT INTO users VALUES
('21wrcxuy-67erfn','John Doe','9700000001','john.doe@example.com','XX, Street Y, ABC City'),
('21wrcxuy-abc123','Jane Smith','9700000002','jane.smith@example.com','YY, Street Z, DEF City');

INSERT INTO bookings VALUES
('bk-09f3e-95hj','2021-09-23 07:36:48','rm-bhf9-aerjn','21wrcxuy-67erfn'),
('bk-nov1-xxxx','2021-11-05 10:00:00','rm-abc1-xxxx','21wrcxuy-abc123'),
('bk-nov2-yyyy','2021-11-15 14:00:00','rm-xyz2-yyyy','21wrcxuy-67erfn'),
('bk-oct1-zzzz','2021-10-10 09:00:00','rm-def3-zzzz','21wrcxuy-abc123');

INSERT INTO items VALUES
('itm-a9e8-q8fu','Tawa Paratha',18),
('itm-a07vh-aer8','Mix Veg',89),
('itm-w978-23u4','Masala Chai',25),
('itm-x001-aaaa','Paneer Butter Masala',120),
('itm-x002-bbbb','Cold Coffee',60);

INSERT INTO booking_commercials VALUES
('q34r-3q4o8-1','bk-09f3e-95hj','bl-0a87y-q340','2021-09-23 12:03:22','itm-a9e8-q8fu',3),
('q3o4-ahf32-2','bk-09f3e-95hj','bl-0a87y-q340','2021-09-23 12:03:22','itm-a07vh-aer8',1),
('row-nov1-3','bk-nov1-xxxx','bl-nov1-0001','2021-11-06 08:00:00','itm-x001-aaaa',2),
('row-nov1-4','bk-nov1-xxxx','bl-nov1-0001','2021-11-06 08:00:00','itm-w978-23u4',5),
('row-nov2-5','bk-nov2-yyyy','bl-nov2-0002','2021-11-16 10:00:00','itm-a07vh-aer8',4),
('row-nov2-6','bk-nov2-yyyy','bl-nov2-0002','2021-11-16 10:00:00','itm-x002-bbbb',3),
('row-oct1-7','bk-oct1-zzzz','bl-oct1-0003','2021-10-11 09:00:00','itm-x001-aaaa',10),
('row-oct1-8','bk-oct1-zzzz','bl-oct1-0003','2021-10-11 09:00:00','itm-a9e8-q8fu',5);