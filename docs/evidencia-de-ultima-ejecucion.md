# Evidencia de ultima ejecucion

## Resumen
- Fecha validada: 2026-04-08
- Zona horaria de trabajo: America/Bogota
- Comando ejecutado: `.\scripts\ejecutar-pruebas.ps1`
- Resultado general: exitoso
- Features: 1
- Escenarios: 1
- Fallos: 0
- Errores: 0
- Omitidos: 0
- Tiempo del set JUnit: 1.060 s

## Datos relevantes de la corrida validada
- `petId`: `1775687576038`
- `initialName`: `pet-karate-1775687576038`
- `updatedName`: `pet-karate-sold-1775687576038`

## Respuesta observada por operacion
- `POST /pet`: `200` en `82 ms`
- `GET /pet/{petId}`: `200` en `76 ms`
- `PUT /pet`: `200` en `80 ms`
- `GET /pet/findByStatus?status=sold`: `200` en `80 ms`

## Archivos de evidencia versionados
- `reports/ultima-ejecucion/karate-reports/karate-summary.html`
- `reports/ultima-ejecucion/karate-reports/feature-html/target.test-classes.petstore.petstore-api.html`
- `reports/ultima-ejecucion/karate-reports/cucumber-json/target.test-classes.petstore.petstore-api.json`
- `reports/ultima-ejecucion/karate-reports/junit-xml/target.test-classes.petstore.petstore-api.xml`
- `reports/ultima-ejecucion/surefire-reports/TEST-petstore.PetStoreTest.xml`

## Lectura tecnica
La corrida confirmo que el flujo solicitado puede automatizarse de forma estable siempre que la validacion por estado se haga sobre la presencia de la mascota creada en la coleccion devuelta por la API publica, en lugar de asumir un conjunto controlado de datos.
