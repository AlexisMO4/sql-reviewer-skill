# Test 01 — Happy Path sin falsos positivos

## Entrada

```sql
-- PostgreSQL; orders(customer_id, created_at) está indexada y customer_id es BIGINT.
SELECT o.id, o.total_amount
FROM orders AS o
WHERE o.customer_id = $1
ORDER BY o.created_at DESC
LIMIT 50;
```

## Resultado esperado

- No hay hallazgos.
- No emitir alertas por `ORDER BY`, falta de índice, tipos, SQL dinámico ni consulta masiva.
- El resumen aclara que no se certifica la consulta fuera del contexto suministrado.
