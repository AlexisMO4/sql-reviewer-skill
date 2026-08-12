-- PostgreSQL; el contexto indica que customer_id es BIGINT e índice de orders(customer_id, created_at).
SELECT o.id, o.created_at, o.total_amount
FROM orders AS o
WHERE o.customer_id = $1
  AND o.created_at >= $2
ORDER BY o.created_at DESC
LIMIT 50;

UPDATE customer_preferences
SET email_opt_in = $1
WHERE customer_id = $2;

DELETE FROM session_tokens
WHERE expires_at < CURRENT_TIMESTAMP;
