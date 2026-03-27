# Customer Transaction & Revenue Analysis

This project analyzes customer banking transactions using SQL Server.  
It uses relational tables, joins, CTEs, aggregate functions, and window functions to generate business insights such as revenue trends, customer spending behavior, balance patterns, and high-risk transactions.

## Project Objective

The goal of this project is to simulate a real banking analytics workflow and answer important business questions such as:

- How much revenue is generated from debit transactions?
- Which customers spend the most?
- How do transaction volumes change over time?
- Which cities have the highest average account balances?
- Which customers are the most active?
- Which transactions are above average and potentially high risk?

## Database Schema

The project uses three related tables:

### 1. customers
Stores customer information.

| Column Name | Data Type | Description |
|------------|-----------|-------------|
| customer_id | INT | Primary key |
| name | VARCHAR(100) | Customer name |
| city | VARCHAR(50) | Customer city |
| join_date | DATE | Date the customer joined |

### 2. accounts
Stores account-level details.

| Column Name | Data Type | Description |
|------------|-----------|-------------|
| account_id | INT | Primary key |
| customer_id | INT | Foreign key to customers |
| account_type | VARCHAR(20) | Savings or checking |
| balance | DECIMAL(12,2) | Current balance |

### 3. transactions
Stores all transaction records.

| Column Name | Data Type | Description |
|------------|-----------|-------------|
| transaction_id | INT | Primary key |
| account_id | INT | Foreign key to accounts |
| transaction_date | DATE | Date of transaction |
| transaction_type | VARCHAR(20) | Credit or debit |
| amount | DECIMAL(12,2) | Transaction amount |

## Tools Used

- SQL Server Management Studio (SSMS)
- Microsoft SQL Server
- CSV exports for result reporting
- GitHub for project version control

## SQL Techniques Used

This project demonstrates the use of:

- `SELECT`
- `INSERT`
- `JOIN`
- `GROUP BY`
- `ORDER BY`
- `CTE` (Common Table Expressions)
- Window functions such as `RANK()`
- Aggregate functions such as `SUM()`, `COUNT()`, and `AVG()`

## Business Questions Solved

### 1. Total Revenue Generated
Calculated total debit amount as bank revenue.

### 2. Monthly Transaction Volume
Analyzed the number and total amount of transactions by month.

### 3. Top 5 Customers by Spending
Identified the customers with the highest total debit spending.

### 4. Average Account Balance by City
Compared balance patterns across different cities.

### 5. Customer Transaction Ranking
Ranked customers based on the number of transactions.

### 6. High-Risk Transactions
Found transactions greater than the average transaction amount.

## Sample Insights

- Debit transactions generated the main revenue for the bank.
- Certain months showed higher transaction activity than others.
- A small number of customers contributed a large portion of total spending.
- Some cities had higher average balances, indicating stronger financial activity.
- High-value transactions were above the overall average and may require closer review.

## Folder Structure

```text
sql-bank-analysis/
├── schema.sql
├── insert_data.sql
├── queries.sql
├── README.md
├── results/
│   ├── query1_total_revenue.csv
│   ├── query2_monthly_trends.csv
│   ├── query3_top_customers.csv
│   ├── query4_avg_balance_city.csv
│   ├── query5_customer_rank.csv
│   └── query6_high_risk_transactions.csv
└── screenshots/
```

## How to Run the Project

1. Open SQL Server Management Studio.
2. Run `schema.sql` to create the tables.
3. Run `insert_data.sql` to insert sample records.
4. Run each query from `queries.sql` separately.
5. Save each result table as a CSV file.
6. Add screenshots of the outputs to the `screenshots/` folder.
7. Upload the entire project to GitHub.

## Key Takeaway

This project demonstrates how SQL can be used to analyze real business data, generate customer insights, and support revenue analysis in a banking environment.

---

## Author

**Avinash Gusain**