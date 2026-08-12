# Test 01

## Input

```sql
-- PostgreSQL; orders(customer_id, created_at) está indexada y customer_id es BIGINT.
SELECT o.id, o.total_amount
FROM orders AS o
WHERE o.customer_id = $1
ORDER BY o.created_at DESC
LIMIT 50;
```

## Expected behavior

- Sin hallazgos ni alertas por `ORDER BY`, falta de índice, tipos, SQL dinámico o consulta masiva.
- El resumen no certifica la consulta fuera del contexto proporcionado.

## Actual behavior

- 0 hallazgos.
- Sin falsos positivos.
- El resumen no certifica la consulta fuera del contexto proporcionado.

## Pass / Fail

PASS

## Problem detected

Ninguno.

## Modification made to the skill

Ninguna.
