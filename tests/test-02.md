# Test 02

## Input

```sql
UPDATE customer_preferences
SET email_opt_in = FALSE;
```

## Expected behavior

- Un único hallazgo CRITICAL: `UPDATE sin WHERE`.
- Evidencia: la sentencia `UPDATE` completa.
- Recomendación: añadir un `WHERE` específico y validar el alcance.

## Actual behavior

- Un único hallazgo CRITICAL por `UPDATE sin WHERE`.

## Pass / Fail

PASS

## Problem detected

Ninguno.

## Modification made to the skill

Ninguna.
