@login
Feature: Inicio de sesión en Demoblaze

  Background:
    * url baseUrl

  Scenario: Usuario y contraseña correctos
    * def usuario = call read('classpath:demoblaze/common/crear-usuario.feature')
    Given path 'login'
    And request { username: '#(usuario.username)', password: '#(usuario.password)' }
    When method post
    Then status 200
    * print 'Respuesta login correcto:', response
    * match response contains 'Auth_token'

  Scenario: Usuario existente con contraseña incorrecta
    * def usuario = call read('classpath:demoblaze/common/crear-usuario.feature')
    * def password = 'password-' + java.lang.System.currentTimeMillis()
    Given path 'login'
    And request { username: '#(usuario.username)', password: '#(password)' }
    When method post
    Then status 200
    * print 'Respuesta login con password incorrecto:', response
    * match response.errorMessage == 'Wrong password.'

  Scenario: Usuario no existente
    * def username = 'qa-' + java.util.UUID.randomUUID()
    * def password = 'password-' + java.lang.System.currentTimeMillis()
    Given path 'login'
    And request { username: '#(username)', password: '#(password)' }
    When method post
    Then status 200
    * print 'Respuesta login usuario no existente:', response
    * match response.errorMessage == 'User does not exist.'
