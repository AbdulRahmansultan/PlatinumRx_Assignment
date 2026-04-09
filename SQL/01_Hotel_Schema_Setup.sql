-- ============================================================
-- 01_Hotel_Schema_Setup.sql
-- Hotel Management System - Table Creation & Sample Data
-- ============================================================

-- Drop tables if they exist (for clean re-runs)
DROP TABLE IF EXISTS booking_commercials;
DROP TABLE IF EXISTS bookings;
DROP TABLE IF EXISTS items;
DROP TABLE IF EXISTS users;

-- ─────────────────────────────────────────
-- TABLE: users
-- ─────────────────────────────────────────
CREATE TABLE users (
    user_id         VARCHAR(50) PRIMARY KEY,
    name            VARCHAR(100),
    phone_number    VARCHAR(15),
    mail_id         VARCHAR(100),
    billing_address TEXT
);

-- ─────────────────────────────────────────
-- TABLE: bookings
-- ─────────────────────────────────────────
CREATE TABLE bookings (
    booking_id      VARCHAR(50) PRIMARY KEY,
    booking_date    DATETIME,
    room_no         VARCHAR(50),
    user_id         VARCHAR(50),
    FOREIGN KEY (user_id) REFERENCES users(user_id)
);

-- ─────────────────────────────────────────
-- TABLE: items
-- ─────────────────────────────────────────
CREATE TABLE items (
    item_id     VARCHAR(50) PRIMARY KEY,
    item_name   VARCHAR(100),
    item_rate   DECIMAL(10, 2)
);

-- ─────────────────────────────────────────
-- TABLE: booking_commercials
-- ─────────────────────────────────────────
CREATE TABLE booking_commercials (
    id              VARCHAR(50) PRIMARY KEY,
    booking_id      VARCHAR(50),
    bill_id         VARCHAR(50),
    bill_date       DATETIME,
    item_id         VARCHAR(50),
    item_quantity   DECIMAL(10, 2),
    FOREIGN KEY (booking_id) REFERENCES bookings(booking_id),
    FOREIGN KEY (item_id) REFERENCES items(item_id)
);

-- ─────────────────────────────────────────
-- SAMPLE DATA
-- ─────────────────────────────────────────

INSERT INTO users VALUES
('21wrcxuy-67erfn', 'John Doe',   '9700000001', 'john.doe@example.com',   '12, Street A, Mumbai'),
('usr-abcd-001',    'Jane Smith', '9700000002', 'jane.smith@example.com', '34, Street B, Delhi'),
('usr-abcd-002',    'Ravi Kumar', '9700000003', 'ravi.kumar@example.com', '56, Street C, Pune'),
('usr-abcd-003',    'Priya Nair', '9700000004', 'priya.nair@example.com', '78, Street D, Chennai');

INSERT INTO items VALUES
('itm-a9e8-q8fu',  'Tawa Paratha',    18.00),
('itm-a07vh-aer8', 'Mix Veg',         89.00),
('itm-w978-23u4',  'Paneer Butter',  150.00),
('itm-x123-abc1',  'Dal Tadka',       75.00),
('itm-x124-abc2',  'Cold Coffee',     60.00),
('itm-x125-abc3',  'Veg Biryani',    120.00);

INSERT INTO bookings VALUES
('bk-09f3e-95hj', '2021-09-23 07:36:48', 'rm-bhf9-aerjn', '21wrcxuy-67erfn'),
('bk-q034-q4oa',  '2021-10-05 10:00:00', 'rm-room-0002',  'usr-abcd-001'),
('bk-q034-q4ob',  '2021-10-15 09:30:00', 'rm-room-0003',  'usr-abcd-002'),
('bk-q034-q4oc',  '2021-11-02 14:00:00', 'rm-room-0004',  'usr-abcd-003'),
('bk-q034-q4od',  '2021-11-10 11:00:00', 'rm-room-0001',  '21wrcxuy-67erfn'),
('bk-q034-q4oe',  '2021-11-20 16:00:00', 'rm-room-0002',  'usr-abcd-001'),
('bk-q034-q4of',  '2021-12-01 08:00:00', 'rm-room-0005',  'usr-abcd-002');

INSERT INTO booking_commercials VALUES
-- September booking (bk-09f3e-95hj) -> bill bl-0a87y-q340
('q34r-3q4o8-q34u', 'bk-09f3e-95hj', 'bl-0a87y-q340', '2021-09-23 12:03:22', 'itm-a9e8-q8fu',  3),
('q3o4-ahf32-o2u4', 'bk-09f3e-95hj', 'bl-0a87y-q340', '2021-09-23 12:03:22', 'itm-a07vh-aer8', 1),
('134lr-oyfo8-3qk4','bk-09f3e-95hj', 'bl-34qhd-r7h8', '2021-09-23 12:05:37', 'itm-w978-23u4',  0.5),

-- October bookings
('bc-oct-001', 'bk-q034-q4oa', 'bl-oct-0001', '2021-10-05 11:00:00', 'itm-a9e8-q8fu',  5),
('bc-oct-002', 'bk-q034-q4oa', 'bl-oct-0001', '2021-10-05 11:00:00', 'itm-a07vh-aer8', 4),
('bc-oct-003', 'bk-q034-q4oa', 'bl-oct-0001', '2021-10-05 11:00:00', 'itm-w978-23u4',  3),
('bc-oct-004', 'bk-q034-q4ob', 'bl-oct-0002', '2021-10-15 10:00:00', 'itm-x123-abc1',  6),
('bc-oct-005', 'bk-q034-q4ob', 'bl-oct-0002', '2021-10-15 10:00:00', 'itm-x124-abc2',  2),
('bc-oct-006', 'bk-q034-q4ob', 'bl-oct-0003', '2021-10-15 10:30:00', 'itm-x125-abc3',  8),

-- November bookings
('bc-nov-001', 'bk-q034-q4oc', 'bl-nov-0001', '2021-11-02 15:00:00', 'itm-a9e8-q8fu',  10),
('bc-nov-002', 'bk-q034-q4oc', 'bl-nov-0001', '2021-11-02 15:00:00', 'itm-a07vh-aer8', 5),
('bc-nov-003', 'bk-q034-q4od', 'bl-nov-0002', '2021-11-10 12:00:00', 'itm-w978-23u4',  4),
('bc-nov-004', 'bk-q034-q4od', 'bl-nov-0002', '2021-11-10 12:00:00', 'itm-x123-abc1',  3),
('bc-nov-005', 'bk-q034-q4oe', 'bl-nov-0003', '2021-11-20 17:00:00', 'itm-x124-abc2',  7),
('bc-nov-006', 'bk-q034-q4oe', 'bl-nov-0003', '2021-11-20 17:00:00', 'itm-x125-abc3',  2),

-- December booking
('bc-dec-001', 'bk-q034-q4of', 'bl-dec-0001', '2021-12-01 09:00:00', 'itm-a9e8-q8fu',  3),
('bc-dec-002', 'bk-q034-q4of', 'bl-dec-0001', '2021-12-01 09:00:00', 'itm-x125-abc3',  5);
