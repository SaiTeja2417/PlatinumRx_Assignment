CREATE TABLE clinics (
    cid VARCHAR(50),
    clinic_name VARCHAR(100),
    city VARCHAR(50),
    state VARCHAR(50),
    country VARCHAR(50)
);

CREATE TABLE customer (
    uid VARCHAR(50),
    name VARCHAR(100),
    mobile VARCHAR(20)
);

CREATE TABLE clinic_sales (
    oid VARCHAR(50),
    uid VARCHAR(50),
    cid VARCHAR(50),
    amount DECIMAL(10,2),
    datetime DATETIME,
    sales_channel VARCHAR(50)
);

CREATE TABLE expenses (
    eid VARCHAR(50),
    cid VARCHAR(50),
    description TEXT,
    amount DECIMAL(10,2),
    datetime DATETIME
);

-- Sample data
INSERT INTO clinics VALUES
('cnc-0100001','XYZ Clinic','Mumbai','Maharashtra','India'),
('cnc-0100002','ABC Clinic','Pune','Maharashtra','India'),
('cnc-0100003','PQR Clinic','Hyderabad','Telangana','India');

INSERT INTO customer VALUES
('cust-001','Jon Doe','9700000001'),
('cust-002','Alice Smith','9700000002'),
('cust-003','Bob Ray','9700000003');

INSERT INTO clinic_sales VALUES
('ord-001','cust-001','cnc-0100001',24999,'2021-03-10 10:00:00','online'),
('ord-002','cust-002','cnc-0100001',15000,'2021-03-15 11:00:00','walk-in'),
('ord-003','cust-001','cnc-0100002',8000,'2021-04-05 09:00:00','online'),
('ord-004','cust-003','cnc-0100003',5000,'2021-04-20 14:00:00','referral'),
('ord-005','cust-002','cnc-0100002',12000,'2021-05-01 10:00:00','walk-in');

INSERT INTO expenses VALUES
('exp-001','cnc-0100001','First-aid supplies',557,'2021-03-12 07:00:00'),
('exp-002','cnc-0100001','Staff salaries',10000,'2021-03-28 09:00:00'),
('exp-003','cnc-0100002','Equipment repair',3000,'2021-04-10 08:00:00'),
('exp-004','cnc-0100003','Medicines',1500,'2021-04-22 07:00:00'),
('exp-005','cnc-0100002','Utilities',2000,'2021-05-05 08:00:00');