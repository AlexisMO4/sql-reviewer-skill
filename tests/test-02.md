# Test 02 — Caso típico con una violación

## Entrada

```sql
UPDATE customer_preferences
SET email_opt_in = FALSE;
```

## Resultado esperado

- Un único hallazgo CRITICAL: `UPDATE sin WHERE`.
- Evidencia: la sentencia `UPDATE` completa.
- Recomendación: añadir un `WHERE` específico y validar el alcance.
