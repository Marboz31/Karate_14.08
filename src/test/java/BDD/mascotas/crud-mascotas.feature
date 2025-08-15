@testall
Feature: CRUD de mascotas

  @test1
  Scenario: Crear una nueva mascota - POST
    Given url 'https://petstore.swagger.io/v2/pet'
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

  @test2
  Scenario: Actualizar mascota - PUT
    * call read('classpath:BDD/mascotas/crud-mascotas.feature@test1')
    Given url 'https://petstore.swagger.io/v2/pet'
    And header Content-Type = 'application/json'
    And request
      """
      {
        "id": 0,
        "category": {
          "id": 0,
          "name": "string"
        },
        "name": "firulais",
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
    When method put
    Then status 200
    * print response
    * def idPet2 = response.id

  @Test3
  Scenario Outline: Consulta de mascota - GET
    Given url 'https://petstore.swagger.io/v2/pet/'+<id>
    And header Content-Type = 'application/json'
    When method get
    Then status 200
    * print 'Este es la mascota', response

  Examples:
    | id |
    | 1 |
    | 2 |
    | 3 |

  @deleteTest
  Scenario: Eliminar mascota - DELETE
    * call read('classpath:BDD/mascotas/crud-mascotas.feature@test2')
    * print 'el Id de la mascota' , idPet2
    Given url 'https://petstore.swagger.io/v2/pet/'+idPet2
    And header Content-Type = 'application/json'
    When method delete
    Then status 200
    * print response

  @flujo
  Scenario: Flujo de mascota
    Given url 'https://petstore.swagger.io/v2/pet'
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

    Given url 'https://petstore.swagger.io/v2/pet'
    And header Content-Type = 'application/json'
    And request
      """
      {
        "id": 0,
        "category": {
          "id": 0,
          "name": "string"
        },
        "name": "firulais",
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
    When method put
    Then status 200
    * print response
    * def idPet2 = response.id


    Given url 'https://petstore.swagger.io/v2/pet/'+idPet2
    And header Content-Type = 'application/json'
    When method delete
    Then status 200
    * print response
