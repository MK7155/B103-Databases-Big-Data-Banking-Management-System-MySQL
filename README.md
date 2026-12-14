# Banking Management System – MySQL

## Project Overview

The Banking Management System is a relational database project developed using MySQL 8.0 and MySQL Workbench. The project is designed to manage essential banking operations, including customer registration, bank accounts, branches, employees, financial transactions, fund transfers, loans, and loan repayments.

The system demonstrates the practical implementation of relational database design, SQL programming, data integrity constraints, stored procedures, transaction management, indexing, triggers, and database views.

This project is developed for academic purposes as a database management prototype.

## Project Objectives

- Design and implement a relational banking database.
- Create tables with primary keys, foreign keys, and integrity constraints.
- Manage customer, account, branch, employee, transaction, and loan information.
- Implement deposit, withdrawal, fund transfer, and loan repayment procedures.
- Demonstrate CRUD operations using SQL.
- Improve query performance using database indexes.
- Maintain account balance history using audit triggers.
- Generate reports using SQL queries and database views.

## Technologies Used

| Technology | Purpose |
|---|---|
| MySQL 8.0 | Relational Database Management System |
| MySQL Workbench | Database development and administration |
| SQL | Database creation, manipulation, and querying |
| Git | Version control |
| GitHub | Project repository and documentation |

## Database Structure

The database is named `banking_management` and consists of nine main tables:

1. `branches` – Stores bank branch information.
2. `customers` – Stores customer details.
3. `employees` – Stores employee information.
4. `accounts` – Maintains customer bank accounts and balances.
5. `transactions` – Records deposits, withdrawals, and related transactions.
6. `account_transfers` – Stores fund transfer details.
7. `loans` – Maintains customer loan information.
8. `loan_payments` – Records loan repayment transactions.
9. `account_audit_log` – Tracks account balance changes.

## Key Features

### Database Design
- Relational database architecture.
- Primary key and foreign key relationships.
- Entity Relationship Diagram (ERD).
- Data integrity constraints.
- Unique and check constraints.

### Banking Operations
- Customer and account management.
- Deposit money.
- Withdraw money.
- Transfer funds between accounts.
- Loan repayment management.

### SQL Implementation
- CREATE, INSERT, UPDATE, and DELETE operations.
- SELECT queries and JOIN operations.
- Stored procedures.
- Transaction management using COMMIT and ROLLBACK.
- Database indexing.
- Audit trigger implementation.

### Reporting and Analysis
- Customer account details view.
- Customer loan details view.
- Transaction report view.
- Account balance categorisation using CASE statements.

## Stored Procedures

The project includes the following stored procedures:

- `deposit_money` – Processes deposits into bank accounts.
- `withdraw_money` – Processes withdrawals with balance validation.
- `transfer_money` – Transfers funds between accounts.
- `repay_loan` – Processes loan repayments and updates outstanding balances.

## Database Views

The following views are implemented:

- `customer_account_details`
- `customer_loan_details`
- `transaction_report`

These views simplify data retrieval and support reporting requirements.

## Installation and Execution

### Prerequisites

- MySQL Server 8.0
- MySQL Workbench
- Git (optional)

### Steps

1. Clone the repository:

   ```bash
  git clone https://github.com/MK7155/B103-Databases-Big-Data-Banking-Management-System-MySQL.gitgit clone https://github.com/MK7155/B103-Databases-Big-Data-Banking-Management-System-MySQL.git
   ```

2. Navigate to the project directory.

3. Open MySQL Workbench.

4. Connect to your MySQL Server.

5. Open the SQL script containing the database creation and table definitions.

6. Execute the SQL scripts in the appropriate order:
   - Database and table creation
   - Sample data insertion
   - Index creation
   - Stored procedure creation
   - Trigger creation
   - View creation
   - Testing and reporting queries

7. Verify the database using SQL queries.

## Testing

The database was tested using sample records and SQL queries to demonstrate:

- Successful deposit operations.
- Withdrawal validation.
- Fund transfers between accounts.
- Loan repayment processing.
- Account balance updates.
- Audit log generation.
- Invalid transaction handling.
- Data retrieval through views and queries.

## Project Limitations

This project is an academic database prototype and is not intended for production banking operations. It does not include complete user authentication, role-based access control, external payment gateway integration, or a comprehensive loan interest and amortisation system.

## Future Enhancements

- Implement user authentication and role-based access control.
- Add automated loan interest calculations.
- Develop a banking dashboard.
- Implement advanced transaction monitoring.
- Enhance security and audit logging.
- Conduct concurrency and performance testing.

## Author

**Mehakdeep Singh**

Student ID: GH1056157

Module: B103 – Databases & Big Data

Project: Banking Management System

## License

This project is licensed under the MIT License. See the `LICENSE` file for details.

---

