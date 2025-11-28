-- STEP 1: Create Database
CREATE DATABASE CreditCardManagement;
USE CreditCardManagement;

-- STEP 2: Create Tables

-- Customers Table
CREATE TABLE Customers (
    customer_id INT PRIMARY KEY,
    name VARCHAR(100) NOT NULL,
    dob DATE,
    phone VARCHAR(15) UNIQUE,
    email VARCHAR(100) UNIQUE,
    address VARCHAR(255)
);

desc table Customers;

-- Credit Cards Table
CREATE TABLE Credit_Cards (
    card_id INT PRIMARY KEY,
    customer_id INT,
    card_number VARCHAR(16) UNIQUE NOT NULL,
    card_type VARCHAR(20), -- Visa, MasterCard, Amex
    expiry_date DATE,
    cvv VARCHAR(4),
    credit_limit DECIMAL(10,2),
    status ENUM('Active', 'Blocked') DEFAULT 'Active',
    FOREIGN KEY (customer_id) REFERENCES Customers(customer_id)
);

-- Transactions Table
CREATE TABLE Transactions (
    transaction_id INT PRIMARY KEY,
    card_id INT,
    date DATETIME DEFAULT CURRENT_TIMESTAMP,
    amount DECIMAL(10,2),
    merchant VARCHAR(100),
    transaction_type ENUM('Purchase', 'Payment', 'Refund'),
    FOREIGN KEY (card_id) REFERENCES Credit_Cards(card_id)
);

-- Payments Table
CREATE TABLE Payments (
    payment_id INT PRIMARY KEY,
    card_id INT,
    payment_date DATETIME DEFAULT CURRENT_TIMESTAMP,
    amount DECIMAL(10,2),
    payment_method ENUM('NetBanking', 'UPI', 'Cash', 'Cheque'),
    FOREIGN KEY (card_id) REFERENCES Credit_Cards(card_id)
);

-- Bills Table
CREATE TABLE Bills (
    bill_id INT PRIMARY KEY,
    card_id INT,
    billing_date DATE,
    due_date DATE,
    total_amount DECIMAL(10,2),
    minimum_due DECIMAL(10,2),
    status ENUM('Paid', 'Unpaid') DEFAULT 'Unpaid',
    FOREIGN KEY (card_id) REFERENCES Credit_Cards(card_id)
);

-- STEP 3: Insert Sample Data

select * from Bills;

-- Customers
INSERT INTO Customers (customer_id, name, dob, phone, email, address) VALUES
(1, 'Rahul Sharma', '1990-05-12', '9876543210', 'rahul.sharma@example.com', 'Delhi, India'),
(2, 'Ananya Gupta', '1985-11-23', '9123456780', 'ananya.gupta@example.com', 'Mumbai, India'),
(3, 'Amit Verma', '1992-03-07', '9988776655', 'amit.verma@example.com', 'Bangalore, India'),
(4, 'Neha Reddy', '1995-08-19', '9812345678', 'neha.reddy@example.com', 'Hyderabad, India'),
(5, 'Karan Mehta', '1988-02-14', '9977665544', 'karan.mehta@example.com', 'Chennai, India'),
(6, 'Simran Kaur', '1993-12-30', '9765432109', 'simran.kaur@example.com', 'Pune, India'),
(7, 'Rohit Singh', '1991-06-11', '9822334455', 'rohit.singh@example.com', 'Kolkata, India'),
(8, 'Priya Nair', '1987-09-25', '9898989898', 'priya.nair@example.com', 'Kerala, India'),
(9, 'Vikram Malhotra', '1989-01-12', '9811111111', 'vikram.malhotra@example.com', 'Delhi, India'),
(10, 'Sneha Kapoor', '1992-04-18', '9822222222', 'sneha.kapoor@example.com', 'Mumbai, India');

-- Credit Cards
INSERT INTO Credit_Cards (card_id, customer_id, card_number, card_type, expiry_date, cvv, credit_limit, status) VALUES
(1, 1, '4111111111111111', 'Visa', '2026-05-31', '123', 100000.00, 'Active'),
(2, 2, '5500000000000004', 'MasterCard', '2025-11-30', '456', 80000.00, 'Active'),
(3, 3, '340000000000009', 'Amex', '2027-01-15', '789', 120000.00, 'Active'),
(4, 4, '6011000000000004', 'Discover', '2026-12-31', '321', 60000.00, 'Active'),
(5, 5, '3528000000000007', 'JCB', '2027-03-30', '654', 70000.00, 'Active'),
(6, 6, '2223000000000009', 'MasterCard', '2025-08-15', '852', 90000.00, 'Blocked'),
(7, 7, '4000000000000002', 'Visa', '2028-01-01', '963', 110000.00, 'Active'),
(8, 8, '5105105105105100', 'MasterCard', '2026-07-10', '741', 95000.00, 'Active'),
(9, 9, '4111111111112222', 'Visa', '2027-02-28', '111', 75000.00, 'Active'),
(10, 10, '5500000000003333', 'MasterCard', '2026-05-31', '222', 85000.00, 'Active');

-- Transactions
INSERT INTO Transactions (transaction_id, card_id, amount, merchant, transaction_type) VALUES
(1, 1, 2500.00, 'Amazon', 'Purchase'),
(2, 1, 1500.00, 'Flipkart', 'Purchase'),
(3, 2, 5000.00, 'Big Bazaar', 'Purchase'),
(4, 3, 10000.00, 'Apple Store', 'Purchase'),
(5, 4, 6000.00, 'BookMyShow', 'Purchase'),
(6, 5, 3500.00, 'Reliance Trends', 'Purchase'),
(7, 6, 8000.00, 'Tanishq', 'Purchase'),
(8, 7, 15000.00, 'Samsung Store', 'Purchase'),
(9, 8, 2500.00, 'Uber', 'Purchase'),
(10, 9, 4200.00, 'Amazon', 'Purchase'),
(11, 10, 2500.00, 'Myntra', 'Purchase'),
(12, 1, 2000.00, 'BillDesk', 'Payment'),
(13, 4, 2000.00, 'BillDesk', 'Payment'),
(14, 7, 7000.00, 'Google Pay', 'Payment'),
(15, 9, 2000.00, 'UPI Payment', 'Payment');

-- Payments
INSERT INTO Payments (payment_id, card_id, amount, payment_method) VALUES
(1, 1, 2000.00, 'NetBanking'),
(2, 2, 3000.00, 'UPI'),
(3, 3, 5000.00, 'Cash'),
(4, 4, 2000.00, 'UPI'),
(5, 5, 4000.00, 'NetBanking'),
(6, 6, 7000.00, 'Cash'),
(7, 7, 8000.00, 'Cheque'),
(8, 8, 3500.00, 'UPI'),
(9, 9, 2000.00, 'UPI'),
(10, 10, 2500.00, 'NetBanking');

-- Bills
INSERT INTO Bills (bill_id, card_id, billing_date, due_date, total_amount, minimum_due, status) VALUES
(1, 1, '2025-09-01', '2025-09-15', 4000.00, 1000.00, 'Paid'),
(2, 2, '2025-09-05', '2025-09-20', 5000.00, 1500.00, 'Unpaid'),
(3, 3, '2025-09-10', '2025-09-25', 10000.00, 3000.00, 'Unpaid'),
(4, 4, '2025-09-02', '2025-09-16', 6000.00, 1500.00, 'Paid'),
(5, 5, '2025-09-03', '2025-09-18', 3500.00, 1200.00, 'Unpaid'),
(6, 6, '2025-09-06', '2025-09-21', 8000.00, 2500.00, 'Unpaid'),
(7, 7, '2025-09-08', '2025-09-23', 15000.00, 5000.00, 'Paid'),
(8, 8, '2025-09-12', '2025-09-27', 2500.00, 1000.00, 'Unpaid'),
(9, 9, '2025-09-01', '2025-09-15', 4200.00, 1200.00, 'Paid'),
(10, 10, '2025-09-02', '2025-09-16', 2500.00, 800.00, 'Unpaid');

-- 1. Show all unpaid bills with customer details
SELECT c.name, cc.card_number, b.total_amount, b.due_date, b.status
FROM Bills b
JOIN Credit_Cards cc ON b.card_id = cc.card_id
JOIN Customers c ON cc.customer_id = c.customer_id
WHERE b.status = 'Unpaid';

-- 2. Find top 5 highest transactions
SELECT t.transaction_id, c.name, t.amount, t.merchant, t.date
FROM Transactions t
JOIN Credit_Cards cc ON t.card_id = cc.card_id
JOIN Customers c ON cc.customer_id = c.customer_id
ORDER BY t.amount DESC
LIMIT 5;

-- 3)Calculate total spending per customer
SELECT c.name, SUM(t.amount) AS total_spent
FROM Transactions t
JOIN Credit_Cards cc ON t.card_id = cc.card_id
JOIN Customers c ON cc.customer_id = c.customer_id
WHERE t.transaction_type = 'Purchase'
GROUP BY c.name
ORDER BY total_spent DESC;

-- 4. Find customers who made late/unpaid payments
SELECT c.name, cc.card_number, b.total_amount, b.due_date, b.status
FROM Bills b
JOIN Credit_Cards cc ON b.card_id = cc.card_id
JOIN Customers c ON cc.customer_id = c.customer_id
WHERE b.status = 'Unpaid' AND b.due_date < CURDATE();

-- 5. Show monthly transaction summary (total purchases each month)
SELECT DATE_FORMAT(t.date, '%Y-%m') AS month, SUM(t.amount) AS total_purchases
FROM Transactions t
WHERE t.transaction_type = 'Purchase'
GROUP BY month
ORDER BY month;

-- 6. Find total payments received per method
SELECT payment_method, SUM(amount) AS total_collected
FROM Payments
GROUP BY payment_method
ORDER BY total_collected DESC;

-- 7. Find customers whose credit card is blocked
SELECT c.name, cc.card_number, cc.status
FROM Credit_Cards cc
JOIN Customers c ON cc.customer_id = c.customer_id
WHERE cc.status = 'Blocked';

-- 8. Show customers who spent more than 10,000 in total

SELECT c.name, SUM(t.amount) AS total_spent
FROM Transactions t
JOIN Credit_Cards cc ON t.card_id = cc.card_id
JOIN Customers c ON cc.customer_id = c.customer_id
WHERE t.transaction_type = 'Purchase'
GROUP BY c.name
HAVING total_spent > 10000
ORDER BY total_spent DESC;














