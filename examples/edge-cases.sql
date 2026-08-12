-- No hay metadatos suficientes para concluir si falta un índice o si la consulta es masiva.
SELECT customer_id, created_at
FROM orders
WHERE status = 'open'
ORDER BY created_at DESC;

-- Uso válido de NULL.
SELECT id, display_name
FROM users
WHERE deleted_at IS NULL;

-- La variable no está identificada como externa: detectar SQL dinámico no parametrizado,
-- pero no analizar automáticamente el SELECT dentro de la cadena.
sql = 'SELECT id FROM users WHERE id = ' + supplied_id;

-- El literal puede ser compatible o no según el dialecto/tipo; no inventar el tipo.
SELECT id
FROM invoices
WHERE issued_at = '2026-01-01';
