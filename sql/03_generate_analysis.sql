SELECT
    SUM(amount) AS total_transaction_amount
FROM transactions;

SELECT
    COUNT(*) AS successful_transactions
FROM transactions
WHERE status = 'Success';

SELECT
    tt.transaction_type,
    COUNT(*) AS total_transactions,
    SUM(t.amount) AS total_amount

FROM transactions t

JOIN transaction_types tt
ON t.type_id = tt.type_id

GROUP BY tt.transaction_type

ORDER BY total_amount DESC;


SELECT
    c.district,
    COUNT(t.transaction_id) AS total_transactions,
    SUM(t.amount) AS total_amount

FROM transactions t

JOIN customers c
ON t.customer_id = c.customer_id

GROUP BY c.district

ORDER BY total_amount DESC;


SELECT
    payment_method,
    COUNT(*) AS total_transactions,
    SUM(amount) AS total_amount,
    AVG(amount) AS average_amount

FROM transactions

GROUP BY payment_method

ORDER BY total_amount DESC;

SELECT
    status,
    COUNT(*) AS total_transactions
FROM transactions
GROUP BY status;

SELECT
    EXTRACT(HOUR FROM transaction_date) AS hour,
    COUNT(*) AS transaction_count

FROM transactions

GROUP BY hour

ORDER BY transaction_count DESC;

SELECT
    c.full_name,

    COUNT(t.transaction_id) AS total_transactions,

    SUM(t.amount) AS total_amount

FROM customers c

JOIN transactions t
ON c.customer_id = t.customer_id

GROUP BY c.full_name

ORDER BY total_amount DESC
LIMIT 10;

SELECT
    m.merchant_name,

    COUNT(t.transaction_id) AS total_transactions,

    SUM(t.amount) AS total_revenue

FROM merchants m

JOIN transactions t
ON m.merchant_id = t.merchant_id

GROUP BY m.merchant_name

ORDER BY total_revenue DESC;

SELECT
    payment_method,

    COUNT(*) AS failed_transactions

FROM transactions

WHERE status = 'Failed'

GROUP BY payment_method

ORDER BY failed_transactions DESC;