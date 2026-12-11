
-- =====================================
-- BankSphere - Bank Management System
-- MySQL Database
-- =====================================

CREATE DATABASE IF NOT EXISTS banksphere_db;

USE banksphere_db;

-- 1. Customers Table
CREATE TABLE customers (
    customer_id INT AUTO_INCREMENT PRIMARY KEY,
    full_name VARCHAR(100) NOT NULL,
    email VARCHAR(100) UNIQUE,
    phone VARCHAR(15) NOT NULL,
    address VARCHAR(255),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

-- 2. Accounts Table
CREATE TABLE accounts (
    account_id INT AUTO_INCREMENT PRIMARY KEY,
    customer_id INT NOT NULL,
    account_number VARCHAR(20) UNIQUE NOT NULL,
    account_type ENUM('Savings', 'Current') DEFAULT 'Savings',
    balance DECIMAL(12,2) DEFAULT 0.00,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,

    FOREIGN KEY (customer_id)
    REFERENCES customers(customer_id),

    CHECK (balance >= 0)
);

-- 3. Transactions Table
CREATE TABLE transactions (
    transaction_id INT AUTO_INCREMENT PRIMARY KEY,
    from_account_id INT NULL,
    to_account_id INT NULL,
    transaction_type ENUM(
        'Deposit',
        'Withdrawal',
        'Transfer'
    ) NOT NULL,
    amount DECIMAL(12,2) NOT NULL,
    transaction_date TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    description VARCHAR(255),

    FOREIGN KEY (from_account_id)
    REFERENCES accounts(account_id),

    FOREIGN KEY (to_account_id)
    REFERENCES accounts(account_id),

    CHECK (amount > 0)
);

-- =====================================
-- SAMPLE CUSTOMER DATA
-- =====================================

INSERT INTO customers
(full_name, email, phone, address)
VALUES
('Rahul Sharma', 'rahul@gmail.com',
 '9876543210', 'Lucknow'),
('Amit Verma', 'amit@gmail.com',
 '9876543211', 'Kanpur');

-- =====================================
-- SAMPLE BANK ACCOUNTS
-- =====================================

INSERT INTO accounts
(customer_id, account_number, account_type, balance)
VALUES
(1, 'BS10001', 'Savings', 10000.00),
(2, 'BS10002', 'Savings', 15000.00);

-- =====================================
-- DEPOSIT MONEY
-- =====================================

UPDATE accounts
SET balance = balance + 2000
WHERE account_number = 'BS10001';

INSERT INTO transactions
(to_account_id, transaction_type, amount, description)
VALUES
(1, 'Deposit', 2000, 'Cash Deposit');

-- =====================================
-- WITHDRAW MONEY
-- =====================================

UPDATE accounts
SET balance = balance - 1000
WHERE account_number = 'BS10001'
AND balance >= 1000;

-- =====================================
-- VIEW CUSTOMER DETAILS
-- =====================================

SELECT * FROM customers;

-- =====================================
-- VIEW ACCOUNT DETAILS
-- =====================================

SELECT * FROM accounts;

-- =====================================
-- VIEW TRANSACTION HISTORY
-- =====================================

SELECT * FROM transactions;

-- =====================================
-- CUSTOMER ACCOUNT REPORT
-- =====================================

SELECT
    c.full_name,
    a.account_number,
    a.account_type,
    a.balance
FROM customers c
JOIN accounts a
ON c.customer_id = a.customer_id;
