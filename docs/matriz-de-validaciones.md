# Matriz de validaciones

| Caso solicitado | Implementacion | Validacion principal | Evidencia |
| --- | --- | --- | --- |
| Anadir una mascota a la tienda | `POST /pet` | Codigo HTTP 200 y respuesta con `id`, `name` y `status=available` esperados | Reporte Karate HTML, JSON y JUnit XML |
| Consultar la mascota ingresada previamente por ID | `GET /pet/{petId}` | La mascota consultada coincide con el `id` y nombre creados en la misma ejecucion | Reporte Karate HTML |
| Actualizar el nombre y el estatus de la mascota a `sold` | `PUT /pet` | La respuesta refleja el nuevo nombre y `status=sold` | Reporte Karate HTML |
| Consultar la mascota modificada por estatus | `GET /pet/findByStatus?status=sold` | La coleccion contiene exactamente la mascota creada en esta ejecucion con los valores actualizados | Reporte Karate HTML y salida de aserciones |

## Variables relevantes de la ejecucion
- `petId`: identificador unico generado con la marca de tiempo de la ejecucion
- `initialName`: nombre inicial de la mascota
- `updatedName`: nombre esperado luego de la actualizacion

## Criterios de aceptacion aplicados
- El flujo completo debe ejecutarse de punta a punta en una sola corrida.
- Todas las aserciones deben pasar.
- La salida debe quedar registrada en reportes consumibles por terceros.
