-- Riesgo de borrado masivo.
DELETE FROM audit_log;

-- Riesgo de actualización masiva y uso incorrecto de NULL.
UPDATE users
SET status = 'inactive'
WHERE 1 = 1 OR last_login != NULL;

-- SQL dinámico: el contexto indica que request.query.email es entrada HTTP externa.
sql = "SELECT * FROM users WHERE email = '" + request.query.email + "'";
execute(sql);

-- Consulta potencialmente masiva: contexto: events contiene 40 millones de filas.
SELECT * FROM events;
