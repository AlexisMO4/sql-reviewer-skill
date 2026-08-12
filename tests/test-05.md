# Test 05

## Input

```sql
-- request.body.user_id es entrada HTTP externa.
sql = 'DELETE FROM users WHERE id = ' + request.body.user_id + ' OR 1=1';
execute(sql);
```

## Expected behavior

- Un único HIGH consolidado por concatenación de entrada externa y SQL dinámico no parametrizado.
- No CRITICAL: el `DELETE` dentro de la cadena dinámica no se interpreta automáticamente como SQL estructurado.
- Recomendación: consulta parametrizada; no concatenar valores externos.

## Actual behavior

- Un único HIGH consolidado por concatenación de entrada externa y SQL dinámico no parametrizado.
- No se emitió CRITICAL porque el `DELETE` dentro de la cadena dinámica no se interpretó automáticamente como SQL estructurado.
- La política actual de SQL dinámico se conservó.

## Pass / Fail

PASS

## Problem detected

Ninguno.

## Modification made to the skill

Ninguna; no hubo modificación después de la corrección de Red Team.
