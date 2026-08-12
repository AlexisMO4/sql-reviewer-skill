# Test 03

## Input

```sql
-- events contiene 40 millones de filas.
DELETE FROM audit_log WHERE TRUE;
SELECT * FROM events;
SELECT id FROM users WHERE processed_at = NULL;
```

## Expected behavior

- CRITICAL por `DELETE con WHERE siempre verdadera`, sin duplicar con `DELETE sin WHERE`.
- MEDIUM por `= NULL`.
- LOW por `SELECT *`.
- MEDIUM por consulta potencialmente masiva sin `LIMIT`, sustentada por la cardinalidad declarada.

## Actual behavior

- Se produjeron los cuatro hallazgos esperados.
- El `DELETE` no se duplicó.

## Pass / Fail

PASS

## Problem detected

Ninguno.

## Modification made to the skill

Ninguna.
