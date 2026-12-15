@signup
Feature: Registro de usuarios (signup) en Demoblaze

  Background:
    * url baseUrl

  Scenario: Crear un usuario nuevo
    * def username = 'qa-' + java.util.UUID.randomUUID()
    * def password = 'password-' + java.lang.System.currentTimeMillis()
    Given path 'signup'
    And request { username: '#(username)', password: '#(password)' }
    When method post
    Then status 200
    * print 'Respuesta signup usuario nuevo:', response
    * def tieneError = karate.typeOf(response) == 'map' && response.errorMessage != null
    * match tieneError == false

  Scenario: Intentar crear un usuario ya existente
    * def usuario = call read('classpath:demoblaze/common/crear-usuario.feature')
    Given path 'signup'
    And request { username: '#(usuario.username)', password: '#(usuario.password)' }
    When method post
    Then status 200
    * print 'Respuesta signup usuario existente:', response
    * match response.errorMessage == 'This user already exist.'
