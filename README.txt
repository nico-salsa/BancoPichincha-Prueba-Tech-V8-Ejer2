BANCO PICHINCHA - PRUEBA TECNICA API PETSTORE CON KARATE

1. Objetivo
Este repositorio automatiza con Karate el flujo solicitado sobre la API publica de Swagger Petstore:
- anadir una mascota
- consultar la mascota creada por id
- actualizar el nombre y el estado a sold
- consultar la mascota modificada por estado

2. Requisitos previos
- Git instalado
- JDK 21 instalado
- Acceso a Internet

La maquina donde se construyo este ejercicio ya contaba con Maven y JDK 21. El proyecto incorpora Maven Wrapper para no depender de una instalacion global de Maven al momento de ejecutar la suite.

3. Estructura relevante
- pom.xml: dependencias y configuracion de Maven
- mvnw / mvnw.cmd: wrapper de Maven
- src/test/java/karate-config.js: configuracion global de Karate
- src/test/java/petstore/petstore-api.feature: escenario principal del ejercicio
- src/test/java/petstore/PetStoreTest.java: runner JUnit para Karate
- scripts/ejecutar-pruebas.ps1: script recomendado de ejecucion en Windows
- docs/: documentacion tecnica, matriz de validaciones y evidencia resumida de la ultima ejecucion
- reports/ultima-ejecucion/: copia versionada de la ultima ejecucion validada
- conclusiones.txt: hallazgos y conclusiones del ejercicio

4. Flujo Git usado en el ejercicio
- main: rama de publicacion
- develop: rama de integracion
- feature/automatizar-petstore-karate: rama de construccion

La regla aplicada fue no llevar cambios directos a main; main solo recibe contenido integrado desde develop y develop solo recibe contenido desde feature.

5. Ejecucion recomendada en Windows
Abra PowerShell en la raiz del proyecto y ejecute:

    .\scripts\ejecutar-pruebas.ps1

Este script:
- detecta una instalacion local de JDK 21 en Eclipse Adoptium
- fija JAVA_HOME para la sesion
- ejecuta la suite con Maven Wrapper
- copia los reportes generados a reports/ultima-ejecucion

6. Ejecucion manual
Si desea correr la suite manualmente:

    $env:JAVA_HOME='C:\Program Files\Eclipse Adoptium\jdk-21.x.x'
    $env:Path="$env:JAVA_HOME\bin;$env:Path"
    .\mvnw.cmd clean test

7. Ubicacion de reportes
Despues de una ejecucion exitosa quedan disponibles:
- target/karate-reports/
- target/surefire-reports/
- reports/ultima-ejecucion/

8. Alcance de las validaciones
La automatizacion valida:
- creacion exitosa de una mascota unica por ejecucion
- consulta posterior por id de la mascota creada
- actualizacion del nombre y del estado a sold
- presencia de la mascota modificada dentro de la busqueda por estado sold

9. Consideraciones del entorno publico
Swagger Petstore es un entorno compartido. Para reducir colisiones:
- se genera un id unico por ejecucion
- se usan nombres trazables por prefijo
- la validacion por estado se hace por pertenencia de la mascota en la coleccion, no por cantidad total de resultados

10. Comandos utiles de Git
Para revisar ramas locales:

    git branch

Para inspeccionar el historial:

    git log --oneline --graph --decorate --all
