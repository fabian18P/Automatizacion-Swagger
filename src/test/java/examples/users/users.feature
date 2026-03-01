@Regression @User
Feature: Automatizar el backend de PetStore - Sección: User
  Background:
    * url apiPetStore
    * def jsonRegisterUser = read('classpath:examples/jsonData/usersData/registerUser.json')
    * def jsonUpdateUser = read('classpath:examples/jsonData/usersData/updateUser.json')

  @U-T01.1 @HappyPath @Smoke @CRUD
  Scenario: Verificar la creacion de usuario mediante una lista
    Given path 'user', 'createWithList'
    And request jsonRegisterUser
    When method post
    Then status 200
    And match response == '#object'
    And match response.message == 'ok'
    And assert responseTime < 10000
    And print response

  @U-T01.2 @UnhappyPath @CRUD
  Scenario Outline: Verificar el fallo al crear un usuario mediante una lista | Status: <Code> - Colocar un <Description>
    Given path 'user', 'createWithList'
    And header Content-Type = 'application/json'
    And request <JsonUser>
    When method post
    Then status <Code>
    And assert responseTime < 10000
    And print response
    Examples:
      | Code |     JsonUser       | Description       |
      | 400  |        '*'         | caracter especial |
      | 405  |       null         | valor vacio       |
      | 500  | [ { "id": "a" } ]  | ID tipo letra     |

  @U-T02.1 @HappyPath @Smoke @CRUD
  Scenario: Verificar la busqueda de un usuario por su Nombre
    * def crearUsuario = call read('users.feature@U-T01.1')
    Given path 'user', jsonRegisterUser[0].username
    When method get
    Then status 200
    And match response == '#object'
    And assert responseTime < 10000
    And print response

  @U-T02.2 @UnhappyPath @CRUD
  Scenario Outline: Verificar el fallo al buscar un usuario por su Nombre | Status: <Code> - Colocar un <Description>
    Given path 'user', <JsonUser>
    When method get
    Then status <Code>
    And assert responseTime < 10000
    And print response
    Examples:
      | Code |JsonUser| Description       |
      | 404  | '*-+'  | caracter especial |
      | 405  |  null  | valor vacio       |

  @U-T03.1 @HappyPath @CRUD
  Scenario: Verificar la actualización de usuario
    * def crearUsuario = call read('users.feature@U-T01.1')
    Given path 'user', jsonUpdateUser.username
    And header Content-Type = 'application/json'
    And request jsonUpdateUser
    When method put
    Then status 200
    And match response.message == String(jsonUpdateUser.id)
    And assert responseTime < 10000
    And print response

  @U-T03.2 @UnhappyPath @CRUD
  Scenario Outline: Verificar el fallo al actualizar un usuario | Status: <Code> - Colocar un <Description>
    Given path 'user', jsonUpdateUser.username
    And header Content-Type = 'application/json'
    And request <JsonUser>
    When method put
    Then status <Code>
    And assert responseTime < 10000
    And print response
    Examples:
      | Code |JsonUser      | Description           |
      | 400  |'{"id":"0",}' | objeto invalido       |
      | 405  | null         | valor vacio           |
      | 500  |'""'          | vacio                 |

  @U-T04.1 @HappyPath @CRUD
  Scenario: Verificar la eliminacion de usuario por Nombre
    * def crearUsuario = call read('users.feature@U-T01.1')
    Given path 'user', jsonRegisterUser[0].username
    When method delete
    Then status 200
    And match response.message == String(jsonRegisterUser[0].username)
    And assert responseTime < 10000
    And print response

  @U-T04.2 @UnhappyPath @CRUD
  Scenario Outline: Verificar el fallo al eliminar un usuario por Nombre | Status: <Code> - Colocar un <Description>
    Given path 'user', <JsonUser>
    When method delete
    Then status <Code>
    And assert responseTime < 10000
    And print response
    Examples:
      | Code |JsonUser| Description           |
      | 404  | '**'   | caracteres especiales |
      | 405  | null   | valor vacio           |

  @U-T05 @HappyPath @Smoke
  Scenario: Verificar el logeo de usuario
    Given path 'user', 'login'
    And params { username: '#(jsonUpdateUser.username)', password: '#(jsonUpdateUser.password)' }
    When method get
    Then status 200
    And match response.message contains 'logged in user session'
    And assert responseTime < 10000
    And print response

  @U-T06 @HappyPath @Smoke
  Scenario: Verificar el cierre de sesion de usuario
    Given path 'user', 'logout'
    And params { username: '#(jsonUpdateUser.username)', password: '#(jsonUpdateUser.password)' }
    When method get
    Then status 200
    And match response.message == 'ok'
    And assert responseTime < 10000
    And print response

  @U-T07.1 @HappyPath @CRUD
  Scenario: Verificar la creacion de usuario mediante un array
    Given path 'user', 'createWithArray'
    And request jsonRegisterUser
    When method post
    Then status 200
    And match response == '#object'
    And match response.message == 'ok'
    And assert responseTime < 10000
    And print response

  @U-T07.2 @UnhappyPath @CRUD
  Scenario Outline: Verificar el fallo al crear un usuario mediante un array | Status: <Code> - Colocar un <Description>
    Given path 'user', 'createWithArray'
    And header Content-Type = 'application/json'
    And request <JsonUser>
    When method post
    Then status <Code>
    And assert responseTime < 10000
    And print response
    Examples:
      | Code |     JsonUser       | Description           |
      | 400  |        '*'         | caracteres especiales |
      | 405  |       null         | valor vacio           |
      | 500  | [ { "id": "a" } ]  | ID tipo letra         |

  @U-T08.1 @HappyPath @Smoke @CRUD
  Scenario: Verificar la creacion de usuario
    Given path 'user'
    And request jsonRegisterUser[0]
    When method post
    Then status 200
    And match response == '#object'
    And match response.message ==  String(jsonRegisterUser[0].id)
    And assert responseTime < 10000
    And print response

  @U-T08.2 @UnhappyPath @CRUD
  Scenario Outline: Verificar el fallo al crear un usuario | Status: Status: <Code> - Colocar un <Description>
    Given path 'user'
    And header Content-Type = 'application/json'
    And request <JsonUser>
    When method post
    Then status <Code>
    And assert responseTime < 10000
    And print response
    Examples:
      | Code |     JsonUser       | Description           |
      | 400  |        '*'         | caracteres especiales |
      | 405  |       null         | valor vacio           |
      | 500  | [ { "id": "a" } ]  | ID tipo letra         |