SELECT
    transaction_id,
    amount,

    CASE

        WHEN amount >= 10000 THEN 'High Value'

        WHEN amount >= 5000 THEN 'Medium Value'

        ELSE 'Low Value'

    END AS transaction_category

FROM transactions;

SELECT

    CASE

        WHEN amount >= 10000 THEN 'High Value'

        WHEN amount >= 5000 THEN 'Medium Value'

        ELSE 'Low Value'

    END AS transaction_category,

    COUNT(*) AS total_transactions

FROM transactions

GROUP BY transaction_category;

WITH district_summary AS (

    SELECT
        c.district,
        SUM(t.amount) AS total_amount

    FROM transactions t

    JOIN customers c
    ON t.customer_id = c.customer_id

    GROUP BY c.district
)

SELECT *

FROM district_summary

ORDER BY total_amount DESC;


SELECT
    c.full_name,

    SUM(t.amount) AS total_amount,

    RANK() OVER (
        ORDER BY SUM(t.amount) DESC
    ) AS customer_rank

FROM transactions t

JOIN customers c
ON t.customer_id = c.customer_id

GROUP BY c.full_name;


SELECT

    DATE(transaction_date) AS transaction_day,

    SUM(amount) AS daily_total,

    SUM(SUM(amount)) OVER (
        ORDER BY DATE(transaction_date)
    ) AS running_total

FROM transactions

GROUP BY transaction_day

ORDER BY transaction_day;

SELECT
    customer_id,
    COUNT(*) AS failed_attempts

FROM transactions

WHERE status = 'Failed'

GROUP BY customer_id

HAVING COUNT(*) >= 1;