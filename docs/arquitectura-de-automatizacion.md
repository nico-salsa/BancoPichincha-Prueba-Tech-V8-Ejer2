# Arquitectura de automatizacion

## Objetivo
Dejar una automatizacion REST simple, reproducible y auditable para el flujo principal solicitado sobre Swagger Petstore, usando Karate como framework y Maven Wrapper como mecanismo de ejecucion.

## Decisiones tecnicas
### Karate sobre Maven Wrapper
Se eligio Karate porque permite expresar el flujo HTTP y las validaciones de forma declarativa. Maven Wrapper asegura que el proyecto pueda ejecutarse sin depender de una instalacion global previa de Maven.

### JDK 21 como base de ejecucion
La version actual de Karate documenta Java 21 o superior como base recomendada. Para evitar inconsistencias entre la instalacion local de Java y Maven, el script de ejecucion fija JAVA_HOME contra una instalacion de JDK 21 antes de correr la suite.

### Datos de prueba dinamicos
Cada ejecucion crea una mascota con identificador y nombre unicos. Esto mejora la estabilidad en un entorno publico compartido y deja trazabilidad en los reportes.

### Reportes operativos y versionados
La ejecucion genera reportes tecnicos en target y luego copia la ultima evidencia validada a reports/ultima-ejecucion para que un revisor tenga una referencia inmediata dentro del repositorio.

## Estructura
```text
.
|-- pom.xml
|-- mvnw
|-- mvnw.cmd
|-- scripts/
|   `-- ejecutar-pruebas.ps1
|-- src/test/java/
|   |-- karate-config.js
|   `-- petstore/
|       |-- PetStoreTest.java
|       `-- petstore-api.feature
|-- docs/
|   |-- arquitectura-de-automatizacion.md
|   `-- matriz-de-validaciones.md
|-- reports/
|   `-- ultima-ejecucion/
|-- README.txt
`-- conclusiones.txt
```

## Criterios de robustez
- No se usan ids fijos.
- No se asume orden de la respuesta en la busqueda por estado.
- Se genera evidencia en HTML, XML y JSON.
- La explicacion detallada del enfoque vive en documentos y no en comentarios de codigo.
