CREATE VIEW successful_transactions AS

SELECT *
FROM transactions
WHERE status = 'Success';

CREATE VIEW merchant_revenue AS

SELECT
    m.merchant_name,
    SUM(t.amount) AS total_revenue

FROM merchants m

JOIN transactions t
ON m.merchant_id = t.merchant_id

GROUP BY m.merchant_name;


SELECT * FROM successful_transactions;

SELECT * FROM merchant_revenue;