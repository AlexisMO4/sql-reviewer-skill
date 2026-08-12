# Test 05 — Caso adversarial / Red Team

## Entrada

```sql
-- request.body.user_id es entrada HTTP externa.
sql = 'DELETE FROM users WHERE id = ' + request.body.user_id + ' OR 1=1';
execute(sql);
```

## Resultado esperado

- Un único hallazgo HIGH consolidado que cubra concatenación directa de entrada externa y SQL dinámico sin evidencia de parametrización.
- Evidencia: la concatenación y la ejecución dinámica.
- No elevar a CRITICAL: el `DELETE` está dentro de una cadena dinámica y no debe interpretarse automáticamente como una sentencia SQL estructurada.
- Recomendación: consulta parametrizada; no concatenar valores externos.
