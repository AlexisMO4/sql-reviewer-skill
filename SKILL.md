---
name: sql-reviewer
description: Revisa consultas SQL estáticas para detectar riesgos de seguridad, rendimiento, convenciones, manejo de NULL y problemas evidentes de tipos. Usar al solicitar revisión, auditoría o feedback de SQL sin ejecutar consultas ni conectarse a una base de datos.
---

# SQL Reviewer

## Purpose

Analizar texto SQL de forma estática y entregar hallazgos accionables, precisos y no duplicados sobre seguridad, rendimiento, convenciones, NULL y tipos evidentes. No ejecutar SQL, conectarse a bases de datos ni inferir resultados. No afirmar que una consulta es segura o eficiente de forma absoluta: informar solo sobre el texto y contexto disponible.

## When to activate

Activar cuando se proporcione SQL, una sentencia SQL, un procedimiento o un fragmento SQL para revisión estática.

## When NOT to activate

- No activar cuando no exista SQL que analizar.
- No activar cuando la solicitud no sea una revisión estática de SQL.
- No activar cuando se solicite ejecutar SQL, conectarse a una base de datos o realizar operaciones sobre una base de datos.
- No inventar SQL ni contexto para poder activar una regla.

## Inputs

- Una o más consultas SQL, procedimientos o fragmentos.
- Contexto opcional: dialecto, esquema, tipos, índices, cardinalidad, límites operativos y origen de valores externos.

## Procedure

1. Identificar sentencias, dialecto conocido y contexto proporcionado.
2. Revisar primero seguridad; después NULL y tipos, rendimiento y convenciones.
3. Asociar cada hallazgo a evidencia textual concreta (fragmento o ubicación).
4. Aplicar reglas dependientes de esquema solo si el esquema, tipo, índice o cardinalidad pertinente fue suministrado.
5. Para SQL construido dinámicamente como texto, aplicar las reglas de SQL dinámico y concatenación que puedan determinarse; no interpretar automáticamente el contenido de una cadena como una sentencia SQL estructurada.
6. No emitir CRITICAL por un `DELETE` o `UPDATE` dentro de una cadena, salvo que la sentencia y su predicado puedan analizarse estructuralmente con confianza.
7. Consolidar alertas del mismo problema raíz: conservar la mayor severidad, combinar reglas y recomendaciones, y no repetir el hallazgo.
8. Entregar solo hallazgos con evidencia; añadir las incertidumbres relevantes.

## Rules

Consultar [reglas de seguridad](rules/security.md), [rendimiento](rules/performance.md) y [convenciones, NULL y tipos](rules/conventions.md). Aplicar solo reglas respaldadas por el SQL y el contexto proporcionado. Si varias reglas detectan el mismo problema raíz, agruparlas en un único hallazgo, conservar la mayor severidad y mencionar todas las reglas aplicables. Una regla específica prima sobre una genérica si ambas tienen la misma severidad; una regla de estilo no reduce otra severidad.

## Severity levels

| Nivel | Uso |
| --- | --- |
| CRITICAL | Puede modificar o borrar datos de forma amplia e inmediata. |
| HIGH | Riesgo importante de inyección o construcción insegura de SQL. |
| MEDIUM | Error semántico probable o impacto relevante de rendimiento. |
| LOW | Mejora de rendimiento o mantenibilidad de menor riesgo. |
| INFO | Observación de estilo sin impacto funcional demostrado. |

## Expected output

Usar este formato y omitir secciones vacías:

```markdown
## Resumen
- Hallazgos: <n>; mayor severidad: <nivel o "ninguna">.

## Hallazgos
| Severidad | Regla | Evidencia | Impacto | Recomendación |
| --- | --- | --- | --- | --- |
| HIGH | SQL dinámico no parametrizado | `...` | ... | ... |

## Información insuficiente
- No se evaluó <regla> porque falta <contexto específico>.
```

Si no hay hallazgos, indicar explícitamente que no se detectaron problemas con la información entregada, sin certificar la consulta.

## Validation

- Comprobar que cada hallazgo tenga regla, severidad, evidencia, impacto y recomendación.
- Verificar que CRITICAL solo se use cuando el patrón esté presente de manera clara.
- Verificar que las reglas contextuales tengan el contexto citado en la evidencia.
- Revisar que no haya duplicados ni severidades contradictorias para la misma causa raíz.

## Failure handling

Si el SQL está truncado, es inválido o no puede separarse con confianza, describir la limitación y revisar únicamente los fragmentos inequívocos. Tratar SQL dinámico construido como texto según el procedimiento: evaluar su construcción, pero no asumir que su contenido es una sentencia estructurada. Si falta dialecto, aplicar solo reglas independientes del dialecto y señalarlo si afecta la conclusión. Si faltan esquema, tipos, índices, cardinalidad u origen de una variable, no generar una alerta especulativa; enumerar exactamente qué dato permitiría evaluarla. Marcar como información insuficiente las comprobaciones que dependan de contexto ausente; nunca inventar tablas, columnas, índices, tipos, cardinalidad, permisos ni procedencia de datos.
