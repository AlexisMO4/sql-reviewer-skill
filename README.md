# sql-reviewer

Skill reutilizable para revisión estática de SQL. Detecta riesgos de seguridad, rendimiento, NULL, tipos evidentes y convenciones sin ejecutar consultas ni conectarse a una base de datos.

## Uso

Proporciona el SQL y, si existe, el dialecto y contexto verificable (esquema, tipos, índices, cardinalidad y procedencia de variables). La salida contiene hallazgos consolidados con severidad, evidencia, impacto y recomendación.

Consulta [SKILL.md](SKILL.md) para el flujo y formato; las reglas están en [rules/](rules/). Los casos de referencia están en [examples/](examples/) y [tests/](tests/).

## Garantías

- No ejecuta SQL ni establece conexiones.
- Prioriza precisión sobre volumen de alertas.
- No inventa metadatos: los controles que requieren contexto se reportan como información insuficiente.
