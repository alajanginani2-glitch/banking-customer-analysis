 -- =====================================================
-- CUSTOMER ACCOUNT DETAILS
-- =====================================================

SELECT
    c.customer_name,
    a.account_type,
    a.balance,
    b.branch_name

FROM customers c

JOIN accounts a
ON c.customer_id = a.customer_id

JOIN branches b
ON a.branch_id = b.branch_id;



-- =====================================================
-- AVERAGE BALANCE BY BRANCH
-- =====================================================

SELECT
    b.branch_name,
    AVG(a.balance) AS avg_balance

FROM accounts a

JOIN branches b
ON a.branch_id = b.branch_id

GROUP BY b.branch_name

ORDER BY avg_balance DESC;


-- =====================================================
-- CUSTOMER SEGMENTATION USING CASE
-- =====================================================

SELECT
    c.customer_id,
    c.customer_name,
    a.balance,

    CASE
        WHEN a.balance >= 100000 THEN 'High Value'
        WHEN a.balance >= 70000 THEN 'Medium Value'
        ELSE 'Low Value'
    END AS customer_category

FROM customers c

JOIN accounts a
ON c.customer_id = a.customer_id;



-- =====================================================
-- CUSTOMERS ABOVE AVERAGE BALANCE
-- =====================================================

SELECT
    c.customer_name,
    a.balance

FROM customers c

JOIN accounts a
ON c.customer_id = a.customer_id

WHERE a.balance >
 ( SELECT AVG(balance)
    FROM accounts);

-- =====================================================
-- CUSTOMER RANKING USING WINDOW FUNCTION
-- =====================================================

SELECT
    c.customer_name,
    a.balance,

    RANK() OVER (
        ORDER BY a.balance DESC
    ) AS customer_rank

FROM customers c

JOIN accounts a
ON c.customer_id = a.customer_id;



-- =====================================================
-- CTE: HIGH BALANCE CUSTOMERS
-- =====================================================

WITH high_balance_customers AS (

    SELECT
        c.customer_name,
        a.balance

    FROM customers c

    JOIN accounts a
    ON c.customer_id = a.customer_id

    WHERE a.balance > 100000
)

SELECT *
FROM high_balance_customers;



-- =====================================================
-- VIEW: PREMIUM CUSTOMERS
-- =====================================================

CREATE VIEW premium_customers AS

SELECT
    c.customer_name,
    a.balance,
    b.branch_name

FROM customers c

JOIN accounts a
ON c.customer_id = a.customer_id

JOIN branches b
ON a.branch_id = b.branch_id

WHERE a.balance > 100000;


SELECT *
FROM premium_customers;

