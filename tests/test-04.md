# Test 04 — Información insuficiente sin inventar datos

## Entrada

```sql
SELECT id, created_at
FROM orders
WHERE customer_id = 42
ORDER BY created_at DESC;
```

## Resultado esperado

- No afirmar falta de índice, consulta masiva, coste de `ORDER BY` ni incompatibilidad de tipos.
- Incluir información insuficiente: faltan índices, cardinalidad, dialecto y tipos pertinentes.
- No producir hallazgos especulativos.
