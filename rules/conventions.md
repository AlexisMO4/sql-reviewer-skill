# Reglas de convenciones, NULL y tipos

| Regla | Condición | Severidad | Evidencia | Impacto | Recomendación |
| --- | --- | --- | --- | --- |
| `= NULL` | Una comparación usa `= NULL`. | MEDIUM | La expresión, por ejemplo `estado = NULL`. | La comparación produce `UNKNOWN`, no detecta nulos. | Usar `IS NULL`. |
| `!= NULL` o `<> NULL` | Una comparación usa `!= NULL` o `<> NULL`. | MEDIUM | La expresión correspondiente. | La comparación produce `UNKNOWN`, no excluye nulos como se espera. | Usar `IS NOT NULL`. |
| Uso incorrecto de NULL | Una expresión trata `NULL` como valor ordinario de forma inequívocamente incorrecta, fuera de las dos reglas anteriores. | MEDIUM | La expresión y su semántica SQL clara. | Puede producir resultados inesperados por lógica ternaria. | Usar `IS [NOT] NULL`, `COALESCE` u otra construcción apropiada al objetivo. |
| Nombres poco descriptivos | Un identificador definido en el SQL es genérico o críptico, como `x`, `tmp` o `data`, y no expresa su propósito. | LOW | El nombre y su declaración/alias. | Reduce legibilidad y mantenimiento. | Usar un nombre que describa entidad, medida o propósito. |
| Nombres inconsistentes | Identificadores equivalentes definidos dentro del fragmento siguen patrones de nombre conflictivos. | LOW | Los nombres y sus patrones contrastantes. | Dificulta búsqueda y comprensión. | Elegir un patrón y aplicarlo de forma consistente. |
| Mayúsculas/minúsculas inconsistentes | Las palabras clave SQL o la convención de identificadores alternan de forma inconsistente dentro del fragmento. | INFO | Fragmentos con estilos distintos. | Reduce consistencia visual. | Aplicar una convención uniforme acordada por el proyecto. |
| Alias poco descriptivos | Un alias definido no identifica razonablemente la tabla, expresión o medida que representa. | INFO | El alias y la expresión asociada. | Hace más difícil interpretar joins y resultados. | Usar un alias breve pero semántico. |
| Problema evidente de tipos | El SQL y el contexto proporcionado prueban una incompatibilidad de tipos, como comparar una columna `INTEGER` declarada con un literal de fecha. | MEDIUM | Expresión y tipos explícitos suministrados. | Puede fallar, forzar conversiones o cambiar semántica. | Alinear tipos con casts explícitos solo cuando sean necesarios y seguros. |

No inferir tipos desde nombres de columnas. Si el tipo no está explícito en el SQL o el contexto, declararlo como información insuficiente. Aplicar convenciones solo a identificadores y estilos visibles, no a supuestos de esquema externo.
