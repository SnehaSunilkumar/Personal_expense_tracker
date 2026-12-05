# Personal Expense Tracker & Financial Analytics Dashboard

A Personal Expense Tracker and Financial Analytics project using **MySQL and Excel 2021** to analyze income, expenses, budgets, savings goals, and spending patterns through SQL queries and an interactive dashboard.

## 1. Project Overview

This project demonstrates how SQL and Excel can be used to manage, analyze, and visualize personal financial data.

The project includes:
- Relational database creation using MySQL.
- Data storage and management.
- SQL-based financial analysis.
- Budget and expense comparison.
- Savings goal tracking.
- Interactive Excel dashboard development.

## 2. Tools & Technologies

- MySQL
- MySQL Workbench
- Microsoft Excel 2021

## 3. Dataset Description

The project uses a synthetic sample dataset. All names, email addresses, and transactions are fictional. All financial amounts are in Indian Rupees (INR).

| File | Description | Records |
|---|---|---:|
| Users.csv | Sample user details | 5 |
| Accounts.csv | User financial accounts | 10 |
| Categories.csv | Income and expense categories | 14 |
| Transactions.csv | Financial transactions | 600 |
| Budgets.csv | Monthly expense budgets | Monthly budget records |
| Savings_Goals.csv | Savings goals | 10 |

**Transaction Date Range:** November 2025 – October 2026.

## 4. Database Structure

The MySQL database contains six relational tables:

1. Users
2. Accounts
3. Categories
4. Transactions
5. Budgets
6. Savings_Goals

### Entity Relationship Diagram

![ER Diagram](Documentation/ER_Diagram.png)

## 5. Data Import Process

The CSV files were imported into MySQL Workbench using the Table Data Import Wizard.

Import order:

1. Users
2. Accounts
3. Categories
4. Transactions
5. Budgets
6. Savings_Goals

The import order follows the foreign-key relationships between tables.

## 6. SQL Analysis

SQL queries were used to perform:

- Data retrieval and filtering
- Aggregate functions
- GROUP BY and HAVING
- INNER JOIN and LEFT JOIN
- Subqueries
- Common Table Expressions (CTEs)
- CASE statements
- Window functions
- Monthly and category-wise financial analysis
- Budget vs Actual analysis
- Savings goal progress analysis

## 7. Excel Dashboard

An interactive financial analytics dashboard was developed using Excel 2021.

### KPI Cards
- Total Income
- Total Expenses
- Net Savings
- Total Transactions

### Dashboard Visualizations
- Monthly Income vs Expenses
- Expense Distribution by Category
- Budget vs Actual Spending
- Top 5 Largest Expenses
- Savings Goals Progress

### Interactive Slicers
- Category
- Account
- Year
- Month

### Dashboard Preview

![Excel Dashboard](Dashboard/Dashboard_Screenshot.png)

## 8. Key Financial Insights

Based on the sample dataset:

| Metric | Value |
|---|---:|
| Total Income | ₹33,82,902.88 |
| Total Expenses | ₹7,69,208.30 |
| Net Savings | ₹26,13,694.58 |
| Total Transactions | 600 |

### Key Findings
- Income exceeds expenses significantly.
- Net savings amount to approximately ₹26.14 lakh.
- Category-wise analysis identifies major spending areas.
- Budget comparisons highlight spending patterns.
- Savings goal analysis helps monitor financial progress.

## 9. Project Objectives

- Design and implement a relational database.
- Practice SQL querying and data analysis.
- Analyze income and expense patterns.
- Evaluate monthly budgets against actual expenses.
- Monitor savings goals.
- Develop an interactive financial dashboard.

## 10. Conclusion

This project demonstrates practical skills in MySQL database management, SQL analysis, data interpretation, and Excel dashboard development. It showcases the process of transforming raw financial data into meaningful insights for better financial planning.

**Project Category:** Data Analytics  
**Tools:** MySQL | Excel 2021
