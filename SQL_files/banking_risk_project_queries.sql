
/*select transaction id,
amount
From transactions
WhERE amount > (
SELECt Avg(amount) 
FROM transactions);  
SELECT COUNT(*)AS total_transaction,
transaction_type
FROM transactions
GROUP by transaction_type
ORDER BY  COUNT(*)DESC  
SELECT COUNT(*) AS total_transactions ,
transaction_type 
FROM transactions
GROUP BY transaction_type 
HAVING total_transactions > 200  

SELECT 
customer_name,=
account_type,
balance
FROM customers 
LEFT JOIN accounts
ON accounts.customer_id = customers.customer_id 
----------AML RISK ANALYSIS
SELECT
customer_name,
country,
risk_level,
kyc_status
FROM customers
WHERE Risk_level = "High"
AND Kyc_status = "Pending" 

SELECT customer_name,
risk_level,
SUM(amount) AS total_transaction_amount
FROM customers
JOIN accounts
ON accounts.customer_id = customers.customer_id
JOIN transactions
ON transactions.account_id = accounts.account_id
GROUP BY customer_name, risk_level
HAVING SUM(amount) >(
   SELECT AVG(amount)
   FROM transactions
)
*/
SELECT
customer_name,
SUM(amount) AS total_amount,
RANK() OVER(ORDER BY sum(amount)) AS customer_rank
FROM customers
JOIN accounts
ON accounts.customer_id = customers.customer_id
JOIN transactions
ON transactions.account_id = accounts.account_id
GROUP BY customer_name
ORDER BY SUM(amount) DESC




