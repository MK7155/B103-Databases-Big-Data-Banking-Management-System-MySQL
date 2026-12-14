# Create the database
CREATE DATABASE IF NOT EXISTS banking_management;

USE banking_management;

-- Verify database
SELECT DATABASE();


# Create the tables

CREATE TABLE branches (
    branch_id INT AUTO_INCREMENT PRIMARY KEY,
    branch_name VARCHAR(100) NOT NULL,
    city VARCHAR(100) NOT NULL,
    address VARCHAR(255),
    phone VARCHAR(20) UNIQUE,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
) ENGINE=InnoDB;

-- Customers table
CREATE TABLE customers (
    customer_id INT AUTO_INCREMENT PRIMARY KEY,
    first_name VARCHAR(50) NOT NULL,
    last_name VARCHAR(50) NOT NULL,
    email VARCHAR(100) NOT NULL UNIQUE,
    phone VARCHAR(20) NOT NULL UNIQUE,
    date_of_birth DATE,
    address VARCHAR(255),
    registration_date DATE NOT NULL DEFAULT (CURRENT_DATE),
    customer_status ENUM(
        'ACTIVE',
        'INACTIVE',
        'BLOCKED'
    ) DEFAULT 'ACTIVE'
) ENGINE=InnoDB;

--- Employees table
CREATE TABLE employees (
    employee_id INT AUTO_INCREMENT PRIMARY KEY,
    branch_id INT NOT NULL,
    first_name VARCHAR(50) NOT NULL,
    last_name VARCHAR(50) NOT NULL,
    position VARCHAR(50) NOT NULL,
    salary DECIMAL(12,2) NOT NULL,
    email VARCHAR(100) UNIQUE,
    hire_date DATE NOT NULL,

    CONSTRAINT fk_employee_branch
        FOREIGN KEY (branch_id)
        REFERENCES branches(branch_id)
        ON UPDATE CASCADE
        ON DELETE RESTRICT,

    CONSTRAINT chk_employee_salary
        CHECK (salary >= 0)
) ENGINE=InnoDB;

-- Accounts table
CREATE TABLE accounts (
    account_id INT AUTO_INCREMENT PRIMARY KEY,
    customer_id INT NOT NULL,
    branch_id INT NOT NULL,
    account_number VARCHAR(20) NOT NULL UNIQUE,

    account_type ENUM(
        'SAVINGS',
        'CURRENT',
        'FIXED_DEPOSIT'
    ) NOT NULL,

    balance DECIMAL(15,2) NOT NULL DEFAULT 0.00,

    account_status ENUM(
        'ACTIVE',
        'INACTIVE',
        'CLOSED'
    ) DEFAULT 'ACTIVE',

    opening_date DATE NOT NULL DEFAULT (CURRENT_DATE),

    CONSTRAINT fk_account_customer
        FOREIGN KEY (customer_id)
        REFERENCES customers(customer_id)
        ON UPDATE CASCADE
        ON DELETE RESTRICT,

    CONSTRAINT fk_account_branch
        FOREIGN KEY (branch_id)
        REFERENCES branches(branch_id)
        ON UPDATE CASCADE
        ON DELETE RESTRICT,

    CONSTRAINT chk_account_balance
        CHECK (balance >= 0)
) ENGINE=InnoDB;

-- Account transfers table
CREATE TABLE account_transfers (
    transfer_id INT AUTO_INCREMENT PRIMARY KEY,

    from_account_id INT NOT NULL,
    to_account_id INT NOT NULL,

    amount DECIMAL(15,2) NOT NULL,

    transfer_date TIMESTAMP DEFAULT CURRENT_TIMESTAMP,

    transfer_status ENUM(
        'COMPLETED',
        'FAILED'
    ) DEFAULT 'COMPLETED',

    CONSTRAINT fk_transfer_from
        FOREIGN KEY (from_account_id)
        REFERENCES accounts(account_id),

    CONSTRAINT fk_transfer_to
        FOREIGN KEY (to_account_id)
        REFERENCES accounts(account_id),

    CONSTRAINT chk_transfer_amount
        CHECK (amount > 0),

    CONSTRAINT chk_different_accounts
        CHECK (from_account_id <> to_account_id)
) ENGINE=InnoDB;

-- Transactions table
CREATE TABLE transactions (
    transaction_id INT AUTO_INCREMENT PRIMARY KEY,

    account_id INT NOT NULL,
    transfer_id INT NULL,

    transaction_type ENUM(
        'DEPOSIT',
        'WITHDRAWAL',
        'TRANSFER_IN',
        'TRANSFER_OUT'
    ) NOT NULL,

    amount DECIMAL(15,2) NOT NULL,

    description VARCHAR(255),

    transaction_date TIMESTAMP DEFAULT CURRENT_TIMESTAMP,

    CONSTRAINT fk_transaction_account
        FOREIGN KEY (account_id)
        REFERENCES accounts(account_id),

    CONSTRAINT fk_transaction_transfer
        FOREIGN KEY (transfer_id)
        REFERENCES account_transfers(transfer_id),

    CONSTRAINT chk_transaction_amount
        CHECK (amount > 0)
) ENGINE=InnoDB;

-- Loans table
CREATE TABLE loans (
    loan_id INT AUTO_INCREMENT PRIMARY KEY,

    customer_id INT NOT NULL,

    loan_type ENUM(
        'PERSONAL',
        'HOME',
        'EDUCATION',
        'BUSINESS',
        'VEHICLE'
    ) NOT NULL,

    principal_amount DECIMAL(15,2) NOT NULL,

    interest_rate DECIMAL(5,2) NOT NULL,

    outstanding_balance DECIMAL(15,2) NOT NULL,

    loan_start_date DATE NOT NULL,

    loan_term_months INT NOT NULL,

    loan_status ENUM(
        'ACTIVE',
        'PAID',
        'DEFAULTED'
    ) DEFAULT 'ACTIVE',

    CONSTRAINT fk_loan_customer
        FOREIGN KEY (customer_id)
        REFERENCES customers(customer_id),

    CONSTRAINT chk_loan_principal
        CHECK (principal_amount > 0),

    CONSTRAINT chk_loan_interest
        CHECK (interest_rate >= 0),

    CONSTRAINT chk_loan_outstanding
        CHECK (outstanding_balance >= 0),

    CONSTRAINT chk_loan_term
        CHECK (loan_term_months > 0)
) ENGINE=InnoDB;

-- Loan payments table
CREATE TABLE loan_payments (
    payment_id INT AUTO_INCREMENT PRIMARY KEY,

    loan_id INT NOT NULL,

    payment_amount DECIMAL(15,2) NOT NULL,

    payment_date TIMESTAMP DEFAULT CURRENT_TIMESTAMP,

    payment_method ENUM(
        'CASH',
        'BANK_TRANSFER',
        'ONLINE'
    ) DEFAULT 'ONLINE',

    CONSTRAINT fk_payment_loan
        FOREIGN KEY (loan_id)
        REFERENCES loans(loan_id),

    CONSTRAINT chk_payment_amount
        CHECK (payment_amount > 0)
) ENGINE=InnoDB;

-- Account audit log table
CREATE TABLE account_audit_log (
    audit_id INT AUTO_INCREMENT PRIMARY KEY,

    account_id INT NOT NULL,

    old_balance DECIMAL(15,2),

    new_balance DECIMAL(15,2),

    changed_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,

    CONSTRAINT fk_audit_account
        FOREIGN KEY (account_id)
        REFERENCES accounts(account_id)
) ENGINE=InnoDB;

# Insert sample data

-- Insert bank branches
INSERT INTO branches
(branch_name, city, address, phone)
VALUES
('Main Branch', 'Kolkata', 'Park Street, Kolkata', '03340000001'),
('Salt Lake Branch', 'Kolkata', 'Sector V, Salt Lake', '03340000002'),
('Delhi Branch', 'New Delhi', 'Connaught Place, Delhi', '01140000003'),
('Mumbai Branch', 'Mumbai', 'Andheri East, Mumbai', '02240000004'),
('Bangalore Branch', 'Bangalore', 'MG Road, Bangalore', '08040000005');


-- Insert customers
INSERT INTO customers
(first_name, last_name, email, phone,
 date_of_birth, address)
VALUES
('Rahul', 'Sharma', 'rahul@gmail.com', '9876500001',
 '1995-04-12', 'Kolkata, India'),

('Priya', 'Das', 'priya@gmail.com', '9876500002',
 '1998-07-22', 'Salt Lake, Kolkata'),

('Amit', 'Verma', 'amit@gmail.com', '9876500003',
 '1990-11-15', 'New Delhi, India'),

('Sneha', 'Roy', 'sneha@gmail.com', '9876500004',
 '1996-02-18', 'Mumbai, India'),

('Arjun', 'Mehta', 'arjun@gmail.com', '9876500005',
 '1992-09-10', 'Bangalore, India'),

('Neha', 'Gupta', 'neha@gmail.com', '9876500006',
 '1997-05-14', 'Kolkata, India'),

('Rohan', 'Sen', 'rohan@gmail.com', '9876500007',
 '1994-08-19', 'Kolkata, India'),

('Ananya', 'Paul', 'ananya@gmail.com', '9876500008',
 '1999-12-05', 'New Delhi, India');
 
-- Insert employees
INSERT INTO employees
(branch_id, first_name, last_name,
 position, salary, email, hire_date)
VALUES
(1, 'Sourav', 'Roy', 'Branch Manager',
 65000, 'sourav@bank.com', '2021-01-10'),

(1, 'Ritika', 'Sen', 'Account Officer',
 42000, 'ritika@bank.com', '2022-03-15'),

(2, 'Karan', 'Das', 'Branch Manager',
 62000, 'karan@bank.com', '2020-05-20'),

(3, 'Mehul', 'Shah', 'Account Officer',
 45000, 'mehul@bank.com', '2023-02-01'),

(4, 'Pooja', 'Patel', 'Loan Officer',
 48000, 'pooja@bank.com', '2022-08-12');
 
-- Insert bank accounts
INSERT INTO accounts
(customer_id, branch_id, account_number,
 account_type, balance)
VALUES
(1, 1, 'ACC100001', 'SAVINGS', 50000),
(2, 2, 'ACC100002', 'SAVINGS', 75000),
(3, 3, 'ACC100003', 'CURRENT', 120000),
(4, 4, 'ACC100004', 'SAVINGS', 90000),
(5, 5, 'ACC100005', 'CURRENT', 150000),
(6, 1, 'ACC100006', 'SAVINGS', 40000),
(7, 1, 'ACC100007', 'FIXED_DEPOSIT', 200000),
(8, 3, 'ACC100008', 'SAVINGS', 60000);

-- Insert loans
INSERT INTO loans
(customer_id, loan_type, principal_amount,
 interest_rate, outstanding_balance,
 loan_start_date, loan_term_months)
VALUES
(1, 'PERSONAL', 200000, 10.5, 180000,
 '2025-01-01', 36),

(2, 'EDUCATION', 500000, 8.5, 450000,
 '2025-03-01', 60),

(3, 'HOME', 2500000, 7.5, 2300000,
 '2024-06-01', 240),

(4, 'VEHICLE', 800000, 9.0, 600000,
 '2025-02-01', 60),

(5, 'BUSINESS', 1000000, 11.0, 900000,
 '2025-04-01', 120);
 
-- Insert sample transaction records
INSERT INTO transactions
(account_id, transaction_type, amount, description)
VALUES
(1, 'DEPOSIT', 10000, 'Initial cash deposit'),
(1, 'WITHDRAWAL', 5000, 'ATM withdrawal'),
(2, 'DEPOSIT', 15000, 'Salary deposit'),
(3, 'DEPOSIT', 20000, 'Business income'),
(4, 'WITHDRAWAL', 3000, 'Cash withdrawal'),
(5, 'DEPOSIT', 25000, 'Business deposit'),
(6, 'DEPOSIT', 5000, 'Initial deposit'),
(7, 'DEPOSIT', 50000, 'Fixed deposit addition'),
(8, 'DEPOSIT', 8000, 'Savings deposit');

# Create indexes

-- Customer search
CREATE INDEX idx_customer_name
ON customers(last_name, first_name);

-- Account searches
CREATE INDEX idx_account_customer
ON accounts(customer_id);

CREATE INDEX idx_account_branch
ON accounts(branch_id);

CREATE INDEX idx_account_status
ON accounts(account_status);

-- Transaction searches
CREATE INDEX idx_transaction_account
ON transactions(account_id);

CREATE INDEX idx_transaction_date
ON transactions(transaction_date);

CREATE INDEX idx_transaction_type
ON transactions(transaction_type);

-- Loan searches
CREATE INDEX idx_loan_customer
ON loans(customer_id);

CREATE INDEX idx_loan_status
ON loans(loan_status);

-- Employee searches
CREATE INDEX idx_employee_branch
ON employees(branch_id);

# Create an audit trigger

DELIMITER //

CREATE TRIGGER trg_account_balance_audit
AFTER UPDATE ON accounts
FOR EACH ROW
BEGIN

    IF OLD.balance <> NEW.balance THEN

        INSERT INTO account_audit_log
        (account_id, old_balance, new_balance)
        VALUES
        (NEW.account_id, OLD.balance, NEW.balance);

    END IF;

END //

DELIMITER ;

# Create stored procedures

-- Deposit money
DELIMITER //

CREATE PROCEDURE deposit_money(
    IN p_account_id INT,
    IN p_amount DECIMAL(15,2)
)
BEGIN

    DECLARE v_status VARCHAR(20);

    DECLARE EXIT HANDLER FOR SQLEXCEPTION
    BEGIN
        ROLLBACK;
        RESIGNAL;
    END;

    IF p_amount <= 0 THEN
        SIGNAL SQLSTATE '45000'
        SET MESSAGE_TEXT = 'Deposit amount must be positive';
    END IF;

    START TRANSACTION;

    SELECT account_status
    INTO v_status
    FROM accounts
    WHERE account_id = p_account_id
    FOR UPDATE;

    IF v_status <> 'ACTIVE' THEN
        SIGNAL SQLSTATE '45000'
        SET MESSAGE_TEXT = 'Account is not active';
    END IF;

    UPDATE accounts
    SET balance = balance + p_amount
    WHERE account_id = p_account_id;

    INSERT INTO transactions
    (account_id, transaction_type, amount, description)
    VALUES
    (p_account_id, 'DEPOSIT', p_amount, 'Cash deposit');

    COMMIT;

END //

DELIMITER ;

-- Withdraw money
DELIMITER //

CREATE PROCEDURE withdraw_money(
    IN p_account_id INT,
    IN p_amount DECIMAL(15,2)
)
BEGIN

    DECLARE v_balance DECIMAL(15,2);
    DECLARE v_status VARCHAR(20);

    DECLARE EXIT HANDLER FOR SQLEXCEPTION
    BEGIN
        ROLLBACK;
        RESIGNAL;
    END;

    IF p_amount <= 0 THEN
        SIGNAL SQLSTATE '45000'
        SET MESSAGE_TEXT = 'Withdrawal amount must be positive';
    END IF;

    START TRANSACTION;

    SELECT balance, account_status
    INTO v_balance, v_status
    FROM accounts
    WHERE account_id = p_account_id
    FOR UPDATE;

    IF v_status <> 'ACTIVE' THEN
        SIGNAL SQLSTATE '45000'
        SET MESSAGE_TEXT = 'Account is not active';
    END IF;

    IF v_balance < p_amount THEN
        SIGNAL SQLSTATE '45000'
        SET MESSAGE_TEXT = 'Insufficient account balance';
    END IF;

    UPDATE accounts
    SET balance = balance - p_amount
    WHERE account_id = p_account_id;

    INSERT INTO transactions
    (account_id, transaction_type, amount, description)
    VALUES
    (p_account_id, 'WITHDRAWAL', p_amount, 'Cash withdrawal');

    COMMIT;

END //

DELIMITER ;

-- Transfer money between accounts
DELIMITER //

CREATE PROCEDURE transfer_money(
    IN p_from_account INT,
    IN p_to_account INT,
    IN p_amount DECIMAL(15,2)
)
BEGIN

    DECLARE v_from_balance DECIMAL(15,2);
    DECLARE v_from_status VARCHAR(20);
    DECLARE v_to_status VARCHAR(20);
    DECLARE v_transfer_id INT;

    DECLARE EXIT HANDLER FOR SQLEXCEPTION
    BEGIN
        ROLLBACK;
        RESIGNAL;
    END;

    IF p_amount <= 0 THEN
        SIGNAL SQLSTATE '45000'
        SET MESSAGE_TEXT = 'Transfer amount must be positive';
    END IF;

    IF p_from_account = p_to_account THEN
        SIGNAL SQLSTATE '45000'
        SET MESSAGE_TEXT = 'Cannot transfer to the same account';
    END IF;

    START TRANSACTION;

    SELECT balance, account_status
    INTO v_from_balance, v_from_status
    FROM accounts
    WHERE account_id = p_from_account
    FOR UPDATE;

    SELECT account_status
    INTO v_to_status
    FROM accounts
    WHERE account_id = p_to_account
    FOR UPDATE;

    IF v_from_status <> 'ACTIVE'
       OR v_to_status <> 'ACTIVE' THEN

        SIGNAL SQLSTATE '45000'
        SET MESSAGE_TEXT = 'Both accounts must be active';

    END IF;

    IF v_from_balance < p_amount THEN

        SIGNAL SQLSTATE '45000'
        SET MESSAGE_TEXT = 'Insufficient balance for transfer';

    END IF;

    INSERT INTO account_transfers
    (from_account_id, to_account_id, amount)
    VALUES
    (p_from_account, p_to_account, p_amount);

    SET v_transfer_id = LAST_INSERT_ID();

    UPDATE accounts
    SET balance = balance - p_amount
    WHERE account_id = p_from_account;

    UPDATE accounts
    SET balance = balance + p_amount
    WHERE account_id = p_to_account;

    INSERT INTO transactions
    (account_id, transfer_id, transaction_type,
     amount, description)
    VALUES
    (p_from_account, v_transfer_id, 'TRANSFER_OUT',
     p_amount, 'Outgoing fund transfer'),

    (p_to_account, v_transfer_id, 'TRANSFER_IN',
     p_amount, 'Incoming fund transfer');

    COMMIT;

END //

DELIMITER ;

-- Repay a loan
DELIMITER //

CREATE PROCEDURE repay_loan(
    IN p_loan_id INT,
    IN p_payment_amount DECIMAL(15,2)
)
BEGIN

    DECLARE v_outstanding DECIMAL(15,2);
    DECLARE v_status VARCHAR(20);

    DECLARE EXIT HANDLER FOR SQLEXCEPTION
    BEGIN
        ROLLBACK;
        RESIGNAL;
    END;

    IF p_payment_amount <= 0 THEN
        SIGNAL SQLSTATE '45000'
        SET MESSAGE_TEXT = 'Payment amount must be positive';
    END IF;

    START TRANSACTION;

    SELECT outstanding_balance, loan_status
    INTO v_outstanding, v_status
    FROM loans
    WHERE loan_id = p_loan_id
    FOR UPDATE;

    IF v_status <> 'ACTIVE' THEN
        SIGNAL SQLSTATE '45000'
        SET MESSAGE_TEXT = 'Loan is not active';
    END IF;

    IF p_payment_amount > v_outstanding THEN
        SIGNAL SQLSTATE '45000'
        SET MESSAGE_TEXT = 'Payment exceeds outstanding balance';
    END IF;

    UPDATE loans
    SET outstanding_balance =
        outstanding_balance - p_payment_amount,
        loan_status =
        CASE
            WHEN outstanding_balance - p_payment_amount = 0
            THEN 'PAID'
            ELSE 'ACTIVE'
        END
    WHERE loan_id = p_loan_id;

    INSERT INTO loan_payments
    (loan_id, payment_amount, payment_method)
    VALUES
    (p_loan_id, p_payment_amount, 'ONLINE');

    COMMIT;

END //

DELIMITER ;

# Execute the stored procedures

-- Deposit Rs. 5,000 into account 1
CALL deposit_money(1, 5000);

-- Withdraw Rs. 2,000 from account 2
CALL withdraw_money(2, 2000);

-- Transfer Rs. 1,000 from account 1 to account 2
CALL transfer_money(1, 2, 1000);

-- Repay Rs. 10,000 towards loan 1
CALL repay_loan(1, 10000);

-- Check the updated balances
SELECT
    account_id,
    account_number,
    balance,
    account_status
FROM accounts
ORDER BY account_id;

-- Check transaction history
SELECT *
FROM transactions
ORDER BY transaction_date DESC;

# Check loan repayments
SELECT *
FROM loan_payments
ORDER BY payment_date DESC;

-- Check audit records
SELECT *
FROM account_audit_log
ORDER BY changed_at DESC;

# CRUD operations

-- CREATE – Insert a new customer
INSERT INTO customers
(first_name, last_name, email, phone, date_of_birth, address)
VALUES
('Kabir', 'Malhotra', 'kabir@gmail.com',
 '9876500009', '1995-06-15', 'Kolkata, India');
 
 -- Verify
 SELECT *
FROM customers
WHERE email = 'kabir@gmail.com';

-- READ – Retrieve customer information
SELECT
    customer_id,
    first_name,
    last_name,
    email,
    phone,
    customer_status
FROM customers;

-- UPDATE – Update customer information
UPDATE customers
SET address = 'New Town, Kolkata, India'
WHERE customer_id = 1;

-- Verify
SELECT *
FROM customers
WHERE customer_id = 1;

-- DELETE – Delete a customer
DELETE FROM customers
WHERE email = 'kabir@gmail.com';

-- Verify
SELECT *
FROM customers
WHERE email = 'kabir@gmail.com';





