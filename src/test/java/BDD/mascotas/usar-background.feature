Feature: crud de mascotas

  Background: Configuración inicial
    * url 'https://petstore.swagger.io'

  @test10
  Scenario: Crear una nueva mascota - POST
    Given path '/v2/pet'
    And header Content-Type = 'application/json'
    And request
      """
      {
        "id": 0,
        "category": {
          "id": 0,
          "name": "string"
        },
        "name": "doggie",
        "photoUrls": [
          "string"
        ],
        "tags": [
          {
            "id": 0,
            "name": "string"
          }
        ],
        "status": "available"
      }
      """
    When method post
    Then status 200
    * match response.name == "doggie"
    * match response.id == "#number"
    * match $.tags == "#[]"
    * def idPet = response.id