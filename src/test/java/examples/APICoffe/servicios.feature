Feature: Servicios API Coffe
  Background:
    * url 'https://webservice.toscacloud.com'

  @crearUsuario
  Scenario: Crear un cafe correctamente
    Given path '/api/v1/Coffees'
    And request
      """
      {
        "name": "Cafe Karate",
        "description": "Cafe creado"
      }
      """
    And header Content-Type = 'application/json'
    When method POST
    Then status 200

    And match response.name == 'Cafe Karate'
    And match response.description == 'Cafe creado'
    And match response.id == '#number'

    * def idCafe = response.id

  Scenario: Consultar cafe creado
    * def resultado = call read('@crearUsuario')
    * def idCafe = resultado.idCafe

    Given path '/api/v1/Coffees', idCafe
    When method GET
    Then status 200

    And match response.id == idCafe
    And match response.name == 'Cafe Karate'

  Scenario: Actualizar cafe
    * def resultado = call read('@crearUsuario')
    * def idCafe = resultado.idCafe
    Given path '/api/v1/Coffees'
    And request
      """
      {
        "id": "#(idCafe)",
        "name": "Cafe Karate Actualizado",
        "description": "Descripcion modificada"
      }
      """
    And header Content-Type = 'application/json'
    When method PUT
    Then status 200

    # Consultar para verificar la actualizacion
    Given path '/api/v1/Coffees', idCafe
    When method GET
    Then status 200

    And match response.id == idCafe
    And match response.name == 'Cafe Karate Actualizado'
    And match response.description == 'Descripcion modificada'

  Scenario: Eliminar y Verificar eliminicacion
    * def resultado = call read('@crearUsuario')
    * def idCafe = resultado.idCafe

    Given path '/api/v1/Coffees'
    And param id = idCafe
    When method DELETE
    Then status 200

  # Verificar que ya no existe
    Given path '/api/v1/Coffees', idCafe
    When method GET
    Then status 204