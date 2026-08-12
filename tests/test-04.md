# Test 04

## Input

```sql
SELECT id, created_at
FROM orders
WHERE customer_id = 42
ORDER BY created_at DESC;
```

## Expected behavior

- Sin alertas especulativas.
- Reportar información insuficiente para índices, cardinalidad, dialecto y tipos pertinentes.

## Actual behavior

- Sin hallazgos especulativos.
- Se reportó información insuficiente para índices, cardinalidad, dialecto y tipos pertinentes.

## Pass / Fail

PASS

## Problem detected

Ninguno.

## Modification made to the skill

Ninguna.
