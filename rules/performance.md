# Reglas de rendimiento

| Regla | Condición | Severidad | Evidencia | Impacto | Recomendación |
| --- | --- | --- | --- | --- |
| SELECT * | Aparece `SELECT *` o equivalente que proyecta todas las columnas. | LOW | La proyección con `*`. | Puede transferir y procesar columnas innecesarias; es frágil ante cambios de esquema. | Enumerar únicamente las columnas requeridas. |
| Consulta potencialmente masiva sin LIMIT | Una consulta de lectura no tiene `LIMIT`/mecanismo equivalente y el contexto permite concluir que puede devolver muchas filas (por ejemplo, tabla grande confirmada sin filtro selectivo). | MEDIUM | Consulta y contexto de cardinalidad/filtros. | Puede consumir memoria, red y tiempo excesivos. | Añadir paginación o un límite adecuado al caso de uso. |
| LIMIT excesivamente grande | Existe un `LIMIT` cuyo valor es grande respecto del límite operativo o la cardinalidad que se proporcionó. | MEDIUM | Valor de `LIMIT` y umbral/contexto proporcionado. | Puede cargar demasiadas filas de una vez. | Reducir el límite y paginar; justificar excepciones. |
| Posible falta de índice | Un filtro, join u ordenación usa columnas para las que el esquema e índices suministrados no muestran un índice utilizable. | MEDIUM | Predicado y definición de índices entregada. | Puede causar escaneos o joins costosos. | Evaluar un índice alineado al predicado y validar con el plan de ejecución. |
| ORDER BY potencialmente costoso | Hay `ORDER BY` y el contexto confirma gran cardinalidad, ausencia de índice utilizable o una expresión costosa. | LOW | `ORDER BY` y el contexto aplicable. | Puede requerir ordenación amplia y aumentar latencia. | Reducir el conjunto antes de ordenar o usar un índice apropiado; validar con el plan. |

No emitir las tres últimas reglas basándose solo en el texto SQL cuando falte el contexto que cada una exige.
