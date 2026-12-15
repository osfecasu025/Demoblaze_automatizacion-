@ignore
Feature: Crear un usuario que sea reutilizable

  Scenario: Crear un usuario nuevo
    * def username = 'qa-' + java.util.UUID.randomUUID()
    * def password = 'password-' + java.lang.System.currentTimeMillis()
    Given url baseUrl
    And path 'signup'
    And request {username: '#(username)', password: '#(password)'}
    When method POST
    Then status 200

