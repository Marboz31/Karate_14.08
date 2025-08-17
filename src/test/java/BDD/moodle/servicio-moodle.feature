@test
Feature: Servicio de Prueba Moodle

  Background: Autenticacion Estudiante
  Given url "https://bensg.com/test-qalab"
  And path "/login/token.php"
  And param username = "st30001"
  And param password = "Password2!"
  And param service = "moodle_mobile_app"
  When method get
  Then status 200
  And def token = response.token
  And print token

  Scenario: Consulta de contenido de curso
  Given url "https://bensg.com/test-qalab"
  And path "/webservice/rest/server.php"
  And param wstoken = token
  And param wsfunction = "core_course_get_contents"
  And param courseid = 2
  When method get
  Then status 200
  And assert responseTime < 1000
#  * match response[0].modules[0].name == "Avisos Prueba"