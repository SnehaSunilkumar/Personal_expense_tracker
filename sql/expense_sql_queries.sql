create database expense_tracker;
use expense_tracker;


CREATE TABLE Users (
    user_id INT AUTO_INCREMENT PRIMARY KEY,
    full_name VARCHAR(100) NOT NULL,
    email VARCHAR(150) NOT NULL UNIQUE,
    password_hash VARCHAR(255) NOT NULL,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE Accounts (
    account_id INT AUTO_INCREMENT PRIMARY KEY,
    user_id INT NOT NULL,
    account_name VARCHAR(100) NOT NULL,
    account_type VARCHAR(50) NOT NULL,
    opening_balance DECIMAL(12,2) NOT NULL DEFAULT 0.00,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,

    FOREIGN KEY (user_id)
    REFERENCES Users(user_id)
);
CREATE TABLE Categories (
    category_id INT AUTO_INCREMENT PRIMARY KEY,
    category_name VARCHAR(100) NOT NULL,
    category_type ENUM('Income', 'Expense') NOT NULL
);
CREATE TABLE Transactions (
    transaction_id INT AUTO_INCREMENT PRIMARY KEY,
    account_id INT NOT NULL,
    category_id INT NOT NULL,
    transaction_type ENUM('Income', 'Expense') NOT NULL,
    amount DECIMAL(12,2) NOT NULL,
    transaction_date DATE NOT NULL,
    description VARCHAR(255),

    FOREIGN KEY (account_id)
    REFERENCES Accounts(account_id),

    FOREIGN KEY (category_id)
    REFERENCES Categories(category_id),

    CHECK (amount > 0)
);
CREATE TABLE Budgets (
    budget_id INT AUTO_INCREMENT PRIMARY KEY,
    user_id INT NOT NULL,
    category_id INT NOT NULL,
    budget_amount DECIMAL(12,2) NOT NULL,
    budget_month TINYINT NOT NULL,
    budget_year SMALLINT NOT NULL,

    FOREIGN KEY (user_id)
    REFERENCES Users(user_id),

    FOREIGN KEY (category_id)
    REFERENCES Categories(category_id),

    UNIQUE (user_id, category_id, budget_month, budget_year),

    CHECK (budget_amount > 0),
    CHECK (budget_month BETWEEN 1 AND 12),
    CHECK (budget_year BETWEEN 2000 AND 2100)
);
CREATE TABLE Savings_Goals (
    goal_id INT AUTO_INCREMENT PRIMARY KEY,
    user_id INT NOT NULL,
    goal_name VARCHAR(150) NOT NULL,
    target_amount DECIMAL(12,2) NOT NULL,
    current_amount DECIMAL(12,2) NOT NULL DEFAULT 0.00,
    target_date DATE,

    FOREIGN KEY (user_id)
    REFERENCES Users(user_id),

    CHECK (target_amount > 0),
    CHECK (current_amount >= 0)
);
SHOW TABLES;
DESC Users;
DESC Accounts;
DESC Categories;
DESC Transactions;
DESC Budgets;
DESC Savings_Goals;
SELECT
    TABLE_NAME,
    COLUMN_NAME,
    CONSTRAINT_NAME,
    REFERENCED_TABLE_NAME,
    REFERENCED_COLUMN_NAME
FROM INFORMATION_SCHEMA.KEY_COLUMN_USAGE
WHERE TABLE_SCHEMA = 'expense_tracker'
AND REFERENCED_TABLE_NAME IS NOT NULL;
SELECT * FROM Users;
SELECT * FROM Categories;
SELECT 'Users' AS Table_Name, COUNT(*) AS Total FROM Users
UNION ALL
SELECT 'Accounts', COUNT(*) FROM Accounts
UNION ALL
SELECT 'Categories', COUNT(*) FROM Categories
UNION ALL
SELECT 'Transactions', COUNT(*) FROM Transactions
UNION ALL
SELECT 'Budgets', COUNT(*) FROM Budgets
UNION ALL
SELECT 'Savings_Goals', COUNT(*) FROM Savings_Goals;
SELECT *
FROM Accounts a
LEFT JOIN Users u ON a.user_id = u.user_id
WHERE u.user_id IS NULL;
SELECT *
FROM Transactions t
LEFT JOIN Accounts a ON t.account_id = a.account_id
WHERE a.account_id IS NULL;
SELECT *
FROM Transactions t
LEFT JOIN Categories c ON t.category_id = c.category_id
WHERE c.category_id IS NULL;
SELECT *
FROM Transactions
LIMIT 20;
USE expense_tracker;

SELECT *
FROM Users;
SELECT full_name, email
FROM Users;
SELECT *
FROM Transactions;
SELECT DISTINCT transaction_type
FROM Transactions;
SELECT DISTINCT account_type
FROM Accounts;
SELECT *
FROM Transactions
WHERE transaction_type = 'Expense';
SELECT *
FROM Transactions
WHERE amount > 5000;
SELECT *
FROM Transactions
WHERE amount BETWEEN 1000 AND 5000;
SELECT *
FROM Transactions
WHERE transaction_type = 'Income';
SELECT *
FROM Transactions
WHERE transaction_type = 'Expense'
AND amount > 2000;
SELECT *
FROM Transactions
ORDER BY amount DESC;
SELECT *
FROM Transactions
ORDER BY amount ASC;
SELECT *
FROM Transactions
ORDER BY transaction_date DESC;
SELECT *
FROM Transactions
ORDER BY amount DESC
LIMIT 5;
SELECT *
FROM Accounts;
SELECT *
FROM Transactions
WHERE transaction_type = 'Expense';
SELECT *
FROM Transactions
WHERE transaction_type = 'Expense'
AND amount > 3000;
SELECT *
FROM Transactions
ORDER BY amount DESC
LIMIT 10;
SELECT *
FROM Transactions
WHERE transaction_type = 'Expense'
order by amount asc LIMIT 5;
SELECT SUM(amount) AS total_income
FROM Transactions
WHERE transaction_type = 'Income';
SELECT SUM(amount) AS total_expenses
FROM Transactions
WHERE transaction_type = 'Expense';
SELECT ROUND(AVG(amount), 2) AS average_transaction
FROM Transactions;
SELECT MAX(amount) AS highest_transaction
FROM Transactions;
SELECT MIN(amount) AS lowest_transaction
FROM Transactions;
SELECT COUNT(*) AS total_transactions
FROM Transactions;
SELECT
    SUM(a.opening_balance) +
    SUM(CASE
        WHEN t.transaction_type = 'Income' THEN t.amount
        WHEN t.transaction_type = 'Expense' THEN -t.amount
        ELSE 0
    END) AS current_balance
FROM Accounts a
LEFT JOIN Transactions t
    ON a.account_id = t.account_id;
    SELECT
    (SELECT SUM(opening_balance) FROM Accounts)
    +
    (SELECT SUM(
        CASE
            WHEN transaction_type = 'Income' THEN amount
            ELSE -amount
        END
    ) FROM Transactions) AS current_balance;
    
SELECT
    YEAR(transaction_date) AS year,
    MONTH(transaction_date) AS month,
    SUM(amount) AS monthly_expenses
FROM Transactions
WHERE transaction_type = 'Expense'
GROUP BY YEAR(transaction_date), MONTH(transaction_date)
ORDER BY year, month;
SELECT
    YEAR(transaction_date) AS year,
    MONTH(transaction_date) AS month,
    SUM(amount) AS monthly_income
FROM Transactions
WHERE transaction_type = 'Income'
GROUP BY YEAR(transaction_date), MONTH(transaction_date)
ORDER BY year, month;
SELECT
    c.category_name,
    SUM(t.amount) AS total_expenses
FROM Transactions t
JOIN Categories c
    ON t.category_id = c.category_id
WHERE t.transaction_type = 'Expense'
GROUP BY c.category_name
ORDER BY total_expenses DESC;
SELECT
    c.category_name,
    SUM(t.amount) AS total_spending
FROM Transactions t
JOIN Categories c
    ON t.category_id = c.category_id
WHERE t.transaction_type = 'Expense'
GROUP BY c.category_name
ORDER BY total_spending DESC
LIMIT 1;
SELECT
    c.category_name,
    SUM(t.amount) AS total_expenses
FROM Transactions t
JOIN Categories c
    ON t.category_id = c.category_id
WHERE t.transaction_type = 'Expense'
GROUP BY c.category_name
HAVING SUM(t.amount) > 10000
ORDER BY total_expenses DESC;
SELECT
    t.transaction_id,
    t.transaction_date,
    c.category_name,
    t.transaction_type,
    t.amount,
    t.description
FROM Transactions t
INNER JOIN Categories c
    ON t.category_id = c.category_id;
SELECT
    t.transaction_id,
    a.account_name,
    a.account_type,
    t.transaction_type,
    t.amount,
    t.transaction_date
FROM Transactions t
INNER JOIN Accounts a
    ON t.account_id = a.account_id;
SELECT
    t.transaction_id,
    u.full_name,
    a.account_name,
    c.category_name,
    t.transaction_type,
    t.amount,
    t.transaction_date,
    t.description
FROM Transactions t
INNER JOIN Accounts a
    ON t.account_id = a.account_id
INNER JOIN Users u
    ON a.user_id = u.user_id
INNER JOIN Categories c
    ON t.category_id = c.category_id
ORDER BY t.transaction_date DESC;
SELECT
    u.full_name,
    SUM(t.amount) AS total_expenses
FROM Users u
INNER JOIN Accounts a
    ON u.user_id = a.user_id
INNER JOIN Transactions t
    ON a.account_id = t.account_id
WHERE t.transaction_type = 'Expense'
GROUP BY u.user_id, u.full_name
ORDER BY total_expenses DESC;
SELECT
    u.user_id,
    u.full_name,
    COUNT(t.transaction_id) AS total_transactions
FROM Users u
LEFT JOIN Accounts a
    ON u.user_id = a.user_id
LEFT JOIN Transactions t
    ON a.account_id = t.account_id
GROUP BY u.user_id, u.full_name;
SELECT
    u.full_name,
    c.category_name,
    b.budget_month,
    b.budget_year,
    b.budget_amount,
    COALESCE(SUM(t.amount), 0) AS actual_expenses,
    b.budget_amount - COALESCE(SUM(t.amount), 0) AS remaining_budget
FROM Budgets b
JOIN Users u
    ON b.user_id = u.user_id
JOIN Categories c
    ON b.category_id = c.category_id
LEFT JOIN Accounts a
    ON a.user_id = b.user_id
LEFT JOIN Transactions t
    ON t.account_id = a.account_id
    AND t.category_id = b.category_id
    AND t.transaction_type = 'Expense'
    AND MONTH(t.transaction_date) = b.budget_month
    AND YEAR(t.transaction_date) = b.budget_year
GROUP BY
    b.budget_id,
    u.full_name,
    c.category_name,
    b.budget_month,
    b.budget_year,
    b.budget_amount
ORDER BY b.budget_year, b.budget_month;
SELECT
    u.full_name,
    s.goal_name,
    s.target_amount,
    s.current_amount,
    ROUND(
        (s.current_amount / s.target_amount) * 100, 2
    ) AS completion_percentage,
    s.target_date
FROM Savings_Goals s
JOIN Users u
    ON s.user_id = u.user_id
ORDER BY completion_percentage DESC;
SELECT
    transaction_id,
    transaction_type,
    amount,
    transaction_date
FROM Transactions
WHERE amount > (
    SELECT AVG(amount)
    FROM Transactions
)
ORDER BY amount DESC;
SELECT category_name, total_expenses
FROM (
    SELECT
        c.category_name,
        SUM(t.amount) AS total_expenses
    FROM Transactions t
    JOIN Categories c
        ON t.category_id = c.category_id
    WHERE t.transaction_type = 'Expense'
    GROUP BY c.category_name
) AS category_summary
ORDER BY total_expenses DESC
LIMIT 1;
SELECT
    user_id,
    full_name,
    total_expenses
FROM (
    SELECT
        u.user_id,
        u.full_name,
        SUM(t.amount) AS total_expenses
    FROM Users u
    JOIN Accounts a ON u.user_id = a.user_id
    JOIN Transactions t ON a.account_id = t.account_id
    WHERE t.transaction_type = 'Expense'
    GROUP BY u.user_id, u.full_name
) AS user_spending
WHERE total_expenses > (
    SELECT AVG(total_spending)
    FROM (
        SELECT SUM(t.amount) AS total_spending
        FROM Accounts a
        JOIN Transactions t ON a.account_id = t.account_id
        WHERE t.transaction_type = 'Expense'
        GROUP BY a.user_id
    ) AS average_spending
);
WITH Monthly_Summary AS (
    SELECT
        YEAR(transaction_date) AS year,
        MONTH(transaction_date) AS month,
        SUM(CASE
            WHEN transaction_type = 'Income' THEN amount
            ELSE 0
        END) AS total_income,
        SUM(CASE
            WHEN transaction_type = 'Expense' THEN amount
            ELSE 0
        END) AS total_expenses
    FROM Transactions
    GROUP BY YEAR(transaction_date), MONTH(transaction_date)
)

SELECT
    year,
    month,
    total_income,
    total_expenses,
    total_income - total_expenses AS monthly_savings
FROM Monthly_Summary
ORDER BY year, month;
WITH Category_Spending AS (
    SELECT
        c.category_name,
        SUM(t.amount) AS total_expenses
    FROM Transactions t
    JOIN Categories c
        ON t.category_id = c.category_id
    WHERE t.transaction_type = 'Expense'
    GROUP BY c.category_name
)

SELECT
    category_name,
    total_expenses
FROM Category_Spending
ORDER BY total_expenses DESC;
WITH Actual_Spending AS (
    SELECT
        a.user_id,
        t.category_id,
        MONTH(t.transaction_date) AS budget_month,
        YEAR(t.transaction_date) AS budget_year,
        SUM(t.amount) AS actual_expenses
    FROM Transactions t
    JOIN Accounts a
        ON t.account_id = a.account_id
    WHERE t.transaction_type = 'Expense'
    GROUP BY
        a.user_id,
        t.category_id,
        YEAR(t.transaction_date),
        MONTH(t.transaction_date)
)

SELECT
    u.full_name,
    c.category_name,
    b.budget_month,
    b.budget_year,
    b.budget_amount,
    COALESCE(s.actual_expenses, 0) AS actual_expenses,
    b.budget_amount - COALESCE(s.actual_expenses, 0) AS remaining_budget
FROM Budgets b
JOIN Users u ON b.user_id = u.user_id
JOIN Categories c ON b.category_id = c.category_id
LEFT JOIN Actual_Spending s
    ON b.user_id = s.user_id
    AND b.category_id = s.category_id
    AND b.budget_month = s.budget_month
    AND b.budget_year = s.budget_year
ORDER BY b.budget_year, b.budget_month;
SELECT
    transaction_id,
    transaction_type,
    amount,
    CASE
        WHEN amount >= 10000 THEN 'High'
        WHEN amount >= 5000 THEN 'Medium'
        ELSE 'Low'
    END AS transaction_category
FROM Transactions;
SELECT
    b.budget_id,
    c.category_name,
    b.budget_amount,
    COALESCE(SUM(t.amount), 0) AS actual_expenses,
    CASE
        WHEN COALESCE(SUM(t.amount), 0) > b.budget_amount
            THEN 'Overspending'
        WHEN COALESCE(SUM(t.amount), 0) = b.budget_amount
            THEN 'Budget Fully Used'
        ELSE 'Under Budget'
    END AS budget_status
FROM Budgets b
JOIN Categories c
    ON b.category_id = c.category_id
LEFT JOIN Accounts a
    ON b.user_id = a.user_id
LEFT JOIN Transactions t
    ON a.account_id = t.account_id
    AND b.category_id = t.category_id
    AND t.transaction_type = 'Expense'
    AND MONTH(t.transaction_date) = b.budget_month
    AND YEAR(t.transaction_date) = b.budget_year
GROUP BY b.budget_id, c.category_name, b.budget_amount;
SELECT
    SUM(CASE
        WHEN transaction_type = 'Income' THEN amount
        ELSE 0
    END) AS total_income,

    SUM(CASE
        WHEN transaction_type = 'Expense' THEN amount
        ELSE 0
    END) AS total_expenses
FROM Transactions;
SELECT
    DATE_FORMAT(transaction_date, '%Y-%m') AS month,
    SUM(CASE
        WHEN transaction_type = 'Income' THEN amount
        ELSE 0
    END) AS income,
    SUM(CASE
        WHEN transaction_type = 'Expense' THEN amount
        ELSE 0
    END) AS expenses
FROM Transactions
GROUP BY DATE_FORMAT(transaction_date, '%Y-%m')
ORDER BY month;
SELECT
    YEAR(transaction_date) AS year,
    SUM(amount) AS yearly_expenses
FROM Transactions
WHERE transaction_type = 'Expense'
GROUP BY YEAR(transaction_date)
ORDER BY year;
SELECT
    DATE_FORMAT(transaction_date, '%Y-%m') AS month,

    SUM(CASE
        WHEN transaction_type = 'Income' THEN amount
        ELSE 0
    END)
    -
    SUM(CASE
        WHEN transaction_type = 'Expense' THEN amount
        ELSE 0
    END) AS monthly_savings

FROM Transactions
GROUP BY DATE_FORMAT(transaction_date, '%Y-%m')
ORDER BY month;
SELECT
    DAYNAME(transaction_date) AS day_name,
    DAYOFWEEK(transaction_date) AS day_number,
    SUM(amount) AS total_expenses
FROM Transactions
WHERE transaction_type = 'Expense'
GROUP BY day_name, day_number
ORDER BY day_number;
SELECT *
FROM Transactions
ORDER BY transaction_date DESC
LIMIT 1;
SELECT
    transaction_id,
    transaction_type,
    amount,
    transaction_date,
    ROW_NUMBER() OVER (
        ORDER BY amount DESC
    ) AS row_num
FROM Transactions;
SELECT
    category_name,
    total_expenses,
    RANK() OVER (
        ORDER BY total_expenses DESC
    ) AS spending_rank
FROM (
    SELECT
        c.category_name,
        SUM(t.amount) AS total_expenses
    FROM Transactions t
    JOIN Categories c
        ON t.category_id = c.category_id
    WHERE t.transaction_type = 'Expense'
    GROUP BY c.category_name
) AS category_summary;
WITH Monthly_Expenses AS (
    SELECT
        DATE_FORMAT(transaction_date, '%Y-%m') AS month,
        SUM(amount) AS total_expenses
    FROM Transactions
    WHERE transaction_type = 'Expense'
    GROUP BY DATE_FORMAT(transaction_date, '%Y-%m')
)

SELECT
    month,
    total_expenses,

    LAG(total_expenses) OVER (
        ORDER BY month
    ) AS previous_month_expenses,

    total_expenses -
    LAG(total_expenses) OVER (
        ORDER BY month
    ) AS expense_difference

FROM Monthly_Expenses;
SELECT
    transaction_date,
    transaction_id,
    amount,

    SUM(amount) OVER (
        ORDER BY transaction_date, transaction_id
        ROWS BETWEEN UNBOUNDED PRECEDING AND CURRENT ROW
    ) AS cumulative_expenses

FROM Transactions
WHERE transaction_type = 'Expense';
WITH Category_Ranking AS (
    SELECT
        c.category_name,
        SUM(t.amount) AS total_expenses,

        DENSE_RANK() OVER (
            ORDER BY SUM(t.amount) DESC
        ) AS spending_rank

    FROM Transactions t
    JOIN Categories c
        ON t.category_id = c.category_id

    WHERE t.transaction_type = 'Expense'

    GROUP BY c.category_name
)

SELECT *
FROM Category_Ranking
WHERE spending_rank <= 3;

-- FINAL FINANCIAL SUMMARY

-- 1. Overall Financial Summary

SELECT
    SUM(CASE WHEN transaction_type = 'Income' THEN amount ELSE 0 END) AS total_income,
    SUM(CASE WHEN transaction_type = 'Expense' THEN amount ELSE 0 END) AS total_expenses,
    SUM(CASE WHEN transaction_type = 'Income' THEN amount
             WHEN transaction_type = 'Expense' THEN -amount ELSE 0 END) AS net_savings,
    COUNT(*) AS total_transactions
FROM Transactions;

-- 2. Monthly Income and Expenses

SELECT
    DATE_FORMAT(transaction_date, '%Y-%m') AS month,
    SUM(CASE WHEN transaction_type = 'Income' THEN amount ELSE 0 END) AS income,
    SUM(CASE WHEN transaction_type = 'Expense' THEN amount ELSE 0 END) AS expenses,
    SUM(CASE WHEN transaction_type = 'Income' THEN amount
             WHEN transaction_type = 'Expense' THEN -amount ELSE 0 END) AS net_savings
FROM Transactions
GROUP BY DATE_FORMAT(transaction_date, '%Y-%m')
ORDER BY month;

-- 3. Category-Wise Spending

SELECT
    c.category_name,
    SUM(t.amount) AS total_spending
FROM Transactions t
JOIN Categories c
    ON t.category_id = c.category_id
WHERE t.transaction_type = 'Expense'
GROUP BY c.category_name
ORDER BY total_spending DESC;

-- 4. Top 5 Largest Expenses

SELECT
    transaction_date,
    description,
    amount
FROM Transactions
WHERE transaction_type = 'Expense'
ORDER BY amount DESC
LIMIT 5;

-- 5. Budget vs Actual Spending

WITH Actual_Spending AS (
    SELECT
        a.user_id,
        t.category_id,
        MONTH(t.transaction_date) AS budget_month,
        YEAR(t.transaction_date) AS budget_year,
        SUM(t.amount) AS actual_spending
    FROM Transactions t
    JOIN Accounts a
        ON t.account_id = a.account_id
    WHERE t.transaction_type = 'Expense'
    GROUP BY
        a.user_id,
        t.category_id,
        YEAR(t.transaction_date),
        MONTH(t.transaction_date)
)
SELECT
    b.budget_year,
    b.budget_month,
    c.category_name,
    b.budget_amount,
    COALESCE(a.actual_spending, 0) AS actual_spending,
    b.budget_amount - COALESCE(a.actual_spending, 0) AS remaining_budget
FROM Budgets b
JOIN Categories c
    ON b.category_id = c.category_id
LEFT JOIN Actual_Spending a
    ON b.user_id = a.user_id
    AND b.category_id = a.category_id
    AND b.budget_month = a.budget_month
    AND b.budget_year = a.budget_year
ORDER BY
    b.budget_year,
    b.budget_month,
    c.category_name;
    
    -- 6. Savings Goals Progress

SELECT
    goal_name,
    target_amount,
    current_amount,
    target_amount - current_amount AS remaining_amount,
    ROUND((current_amount / target_amount) * 100, 2) AS completion_percentage
FROM Savings_Goals
ORDER BY completion_percentage DESC;

-- 7. User-Wise Financial Summary

SELECT
    u.full_name,
    SUM(CASE WHEN t.transaction_type = 'Income' THEN t.amount ELSE 0 END) AS total_income,
    SUM(CASE WHEN t.transaction_type = 'Expense' THEN t.amount ELSE 0 END) AS total_expenses,
    SUM(CASE WHEN t.transaction_type = 'Income' THEN t.amount
             WHEN t.transaction_type = 'Expense' THEN -t.amount ELSE 0 END) AS net_savings
FROM Users u
LEFT JOIN Accounts a
    ON u.user_id = a.user_id
LEFT JOIN Transactions t
    ON a.account_id = t.account_id
GROUP BY
    u.user_id,
    u.full_name
ORDER BY net_savings DESC;

-- 8. Category and Transaction Type Consistency Check

SELECT
    t.transaction_id,
    t.transaction_type,
    c.category_name,
    c.category_type
FROM Transactions t
JOIN Categories c
    ON t.category_id = c.category_id
WHERE t.transaction_type <> c.category_type;