Feature: Flujo principal de mascotas en Swagger Petstore

  Background:
    * url baseUrl
    * configure headers = { Accept: 'application/json', 'Content-Type': 'application/json', api_key: apiKey }
    * def petId = java.lang.System.currentTimeMillis()
    * def seed = '' + petId
    * def initialName = 'pet-karate-' + seed
    * def updatedName = 'pet-karate-sold-' + seed
    * def category = { id: 501, name: 'automatizacion' }
    * def tags = [{ id: 601, name: 'karate' }, { id: 602, name: 'petstore' }]
    * def newPet = { id: petId, category: category, name: initialName, photoUrls: ['https://example.com/petstore-karate.png'], tags: tags, status: 'available' }
    * print { petId: petId, initialName: initialName, updatedName: updatedName }

  @petstore @flujo-principal
  Scenario: Crear consultar actualizar y validar una mascota
    Given path 'pet'
    And request newPet
    When method post
    Then status 200
    And match response contains { id: '#(petId)', name: '#(initialName)', status: 'available' }
    * def updatedPet = response
    * set updatedPet.name = updatedName
    * set updatedPet.status = 'sold'

    Given path 'pet', petId
    When method get
    Then status 200
    And match response contains { id: '#(petId)', name: '#(initialName)', status: 'available' }

    Given path 'pet'
    And request updatedPet
    When method put
    Then status 200
    And match response contains { id: '#(petId)', name: '#(updatedName)', status: 'sold' }

    * configure retry = { count: 5, interval: 1000 }
    Given path 'pet/findByStatus'
    And param status = 'sold'
    And retry until karate.filter(response, function(p){ return p.id == petId && p.name == updatedName && p.status == 'sold' }).length == 1
    When method get
    Then status 200
    * def matchedPets = karate.filter(response, function(p){ return p.id == petId })
    * match matchedPets == '#[1]'
    * match matchedPets[0] contains { id: '#(petId)', name: '#(updatedName)', status: 'sold' }
