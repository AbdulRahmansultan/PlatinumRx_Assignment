-- ============================================================
-- 03_Clinic_Schema_Setup.sql
-- Clinic Management System - Table Creation & Sample Data
-- ============================================================

DROP TABLE IF EXISTS clinic_sales;
DROP TABLE IF EXISTS expenses;
DROP TABLE IF EXISTS clinics;
DROP TABLE IF EXISTS customer;

-- ─────────────────────────────────────────
-- TABLE: clinics
-- ─────────────────────────────────────────
CREATE TABLE clinics (
    cid         VARCHAR(50) PRIMARY KEY,
    clinic_name VARCHAR(100),
    city        VARCHAR(100),
    state       VARCHAR(100),
    country     VARCHAR(100)
);

-- ─────────────────────────────────────────
-- TABLE: customer
-- ─────────────────────────────────────────
CREATE TABLE customer (
    uid     VARCHAR(50) PRIMARY KEY,
    name    VARCHAR(100),
    mobile  VARCHAR(15)
);

-- ─────────────────────────────────────────
-- TABLE: clinic_sales
-- ─────────────────────────────────────────
CREATE TABLE clinic_sales (
    oid           VARCHAR(50) PRIMARY KEY,
    uid           VARCHAR(50),
    cid           VARCHAR(50),
    amount        DECIMAL(12, 2),
    datetime      DATETIME,
    sales_channel VARCHAR(50),
    FOREIGN KEY (uid) REFERENCES customer(uid),
    FOREIGN KEY (cid) REFERENCES clinics(cid)
);

-- ─────────────────────────────────────────
-- TABLE: expenses
-- ─────────────────────────────────────────
CREATE TABLE expenses (
    eid         VARCHAR(50) PRIMARY KEY,
    cid         VARCHAR(50),
    description VARCHAR(200),
    amount      DECIMAL(12, 2),
    datetime    DATETIME,
    FOREIGN KEY (cid) REFERENCES clinics(cid)
);

-- ─────────────────────────────────────────
-- SAMPLE DATA
-- ─────────────────────────────────────────

INSERT INTO clinics VALUES
('cnc-0100001', 'HealthFirst Clinic',   'Mumbai',    'Maharashtra', 'India'),
('cnc-0100002', 'CareWell Clinic',      'Pune',      'Maharashtra', 'India'),
('cnc-0100003', 'MediCure Clinic',      'Chennai',   'Tamil Nadu',  'India'),
('cnc-0100004', 'QuickHeal Clinic',     'Hyderabad', 'Telangana',   'India'),
('cnc-0100005', 'LifeCare Clinic',      'Delhi',     'Delhi',       'India'),
('cnc-0100006', 'SunRise Health Clinic','Nagpur',    'Maharashtra', 'India');

INSERT INTO customer VALUES
('cust-001', 'Jon Doe',     '9700000001'),
('cust-002', 'Anita Rao',   '9700000002'),
('cust-003', 'Ravi Sharma', '9700000003'),
('cust-004', 'Priya Singh', '9700000004'),
('cust-005', 'Karan Mehta', '9700000005');

INSERT INTO clinic_sales VALUES
-- Jan 2021
('ord-001', 'cust-001', 'cnc-0100001', 24999, '2021-01-10 09:00:00', 'online'),
('ord-002', 'cust-002', 'cnc-0100001', 15000, '2021-01-15 10:30:00', 'walk-in'),
('ord-003', 'cust-003', 'cnc-0100002', 30000, '2021-01-20 11:00:00', 'referral'),
('ord-004', 'cust-004', 'cnc-0100003', 8000,  '2021-01-25 14:00:00', 'online'),
-- Feb 2021
('ord-005', 'cust-001', 'cnc-0100001', 20000, '2021-02-05 09:00:00', 'walk-in'),
('ord-006', 'cust-005', 'cnc-0100004', 45000, '2021-02-12 11:00:00', 'online'),
('ord-007', 'cust-002', 'cnc-0100005', 12000, '2021-02-18 13:00:00', 'referral'),
-- Mar 2021
('ord-008', 'cust-003', 'cnc-0100001', 18000, '2021-03-01 10:00:00', 'online'),
('ord-009', 'cust-004', 'cnc-0100002', 22000, '2021-03-10 12:00:00', 'walk-in'),
('ord-010', 'cust-001', 'cnc-0100003', 35000, '2021-03-20 15:00:00', 'referral'),
-- Apr 2021
('ord-011', 'cust-005', 'cnc-0100004', 27000, '2021-04-05 09:00:00', 'online'),
('ord-012', 'cust-002', 'cnc-0100005', 14000, '2021-04-15 11:00:00', 'walk-in'),
('ord-013', 'cust-003', 'cnc-0100006', 9000,  '2021-04-22 14:00:00', 'online'),
-- May - Dec (abbreviated for sample completeness)
('ord-014', 'cust-004', 'cnc-0100001', 16000, '2021-05-08 10:00:00', 'referral'),
('ord-015', 'cust-005', 'cnc-0100002', 21000, '2021-06-14 11:00:00', 'online'),
('ord-016', 'cust-001', 'cnc-0100003', 33000, '2021-07-19 13:00:00', 'walk-in'),
('ord-017', 'cust-002', 'cnc-0100004', 28000, '2021-08-25 09:00:00', 'online'),
('ord-018', 'cust-003', 'cnc-0100005', 17000, '2021-09-11 12:00:00', 'referral'),
('ord-019', 'cust-004', 'cnc-0100006', 11000, '2021-10-07 14:00:00', 'online'),
('ord-020', 'cust-005', 'cnc-0100001', 39000, '2021-11-03 10:00:00', 'walk-in'),
('ord-021', 'cust-001', 'cnc-0100002', 26000, '2021-12-15 11:00:00', 'online');

INSERT INTO expenses VALUES
('exp-001', 'cnc-0100001', 'First-aid supplies',  557,   '2021-01-10 07:36:48'),
('exp-002', 'cnc-0100001', 'Staff salaries',       12000, '2021-01-31 18:00:00'),
('exp-003', 'cnc-0100002', 'Equipment maintenance',3500,  '2021-01-20 09:00:00'),
('exp-004', 'cnc-0100003', 'Medicines',            2200,  '2021-01-25 10:00:00'),
('exp-005', 'cnc-0100001', 'Utilities',            1800,  '2021-02-05 08:00:00'),
('exp-006', 'cnc-0100004', 'Staff salaries',       15000, '2021-02-28 18:00:00'),
('exp-007', 'cnc-0100005', 'Rent',                 8000,  '2021-02-18 09:00:00'),
('exp-008', 'cnc-0100001', 'Marketing',            2500,  '2021-03-01 09:00:00'),
('exp-009', 'cnc-0100002', 'Staff salaries',       10000, '2021-03-31 18:00:00'),
('exp-010', 'cnc-0100003', 'Equipment purchase',   5000,  '2021-03-20 11:00:00'),
('exp-011', 'cnc-0100004', 'Utilities',            1200,  '2021-04-05 08:00:00'),
('exp-012', 'cnc-0100005', 'Medicines',            3000,  '2021-04-15 10:00:00'),
('exp-013', 'cnc-0100006', 'Rent',                 6000,  '2021-04-22 09:00:00'),
('exp-014', 'cnc-0100001', 'Staff salaries',       12000, '2021-05-31 18:00:00'),
('exp-015', 'cnc-0100002', 'Utilities',            1500,  '2021-06-14 08:00:00'),
('exp-016', 'cnc-0100003', 'Marketing',            2000,  '2021-07-19 09:00:00'),
('exp-017', 'cnc-0100004', 'Medicines',            4000,  '2021-08-25 10:00:00'),
('exp-018', 'cnc-0100005', 'Staff salaries',       9000,  '2021-09-11 18:00:00'),
('exp-019', 'cnc-0100006', 'Equipment maintenance',2800,  '2021-10-07 11:00:00'),
('exp-020', 'cnc-0100001', 'Rent',                 7000,  '2021-11-03 09:00:00'),
('exp-021', 'cnc-0100002', 'Staff salaries',       11000, '2021-12-31 18:00:00');
