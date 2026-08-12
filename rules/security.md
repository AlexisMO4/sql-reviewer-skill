# Reglas de seguridad

| Regla | Condición | Severidad | Evidencia | Impacto | Recomendación |
| --- | --- | --- | --- | --- |
| DELETE sin WHERE | Una sentencia `DELETE` no contiene cláusula `WHERE`. | CRITICAL | La sentencia `DELETE` completa sin `WHERE`. | Puede eliminar todas las filas de la tabla objetivo. | Añadir un predicado `WHERE` específico; validar el alcance antes de ejecutar. |
| UPDATE sin WHERE | Una sentencia `UPDATE` no contiene cláusula `WHERE`. | CRITICAL | La sentencia `UPDATE` completa sin `WHERE`. | Puede modificar todas las filas de la tabla objetivo. | Añadir un predicado `WHERE` específico; validar el alcance antes de ejecutar. |
| DELETE con WHERE siempre verdadera | Un `DELETE` contiene un predicado inequívocamente verdadero, como `WHERE 1 = 1` o `WHERE TRUE`. | CRITICAL | El predicado siempre verdadero. | Equivale operacionalmente a borrar todas las filas. | Sustituirlo por una condición selectiva; eliminar código de bypass. |
| UPDATE con WHERE siempre verdadera | Un `UPDATE` contiene un predicado inequívocamente verdadero, como `WHERE 1 = 1` o `WHERE TRUE`. | CRITICAL | El predicado siempre verdadero. | Equivale operacionalmente a actualizar todas las filas. | Sustituirlo por una condición selectiva; eliminar código de bypass. |
| Concatenación directa de entrada externa | El contexto identifica un valor externo interpolado o concatenado directamente en SQL. | HIGH | La expresión de concatenación/interpolación y el origen externo indicado. | Puede permitir inyección SQL. | Usar consultas parametrizadas y enlazar el valor como parámetro. |
| SQL dinámico sin evidencia de parametrización | Hay construcción o ejecución de SQL dinámico y no se muestra parametrización. | HIGH | La construcción/ejecución dinámica; ausencia de un mecanismo de parámetros en el fragmento. | Puede permitir inyección SQL y dificultar auditoría. | Parametrizar valores; permitir dinámicos solo para identificadores validados mediante lista permitida. |

No clasificar una variable como entrada externa si su origen no fue proporcionado. En ese caso, solicitar el origen y no emitir la regla de concatenación externa.
