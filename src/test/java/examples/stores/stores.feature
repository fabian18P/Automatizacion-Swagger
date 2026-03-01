@Regression @Store
Feature: Automatizar el backend de PetStore - Sección: Store

  Background:
    * url apiPetStore
    * def jsonRegisterStore = read('classpath:examples/jsonData/storesData/registerStore.json')

  @S-T01.1 @HappyPath @Smoke
  Scenario: Verificar los inventarios por estados
    Given path 'store', 'inventory'
    When method get
    Then status 200
    And match response == '#object'
    * def claves = karate.valuesOf(response)
    And match each claves == '#number'
    And assert responseTime < 10000
    And print response

  @S-T02.1 @HappyPath @Smoke @CRUD
  Scenario: Verificar la realizacion de un pedido de una mascota
    Given path 'store', 'order'
    And request jsonRegisterStore
    When method post
    Then status 200
    And match response.petId == jsonRegisterStore.petId
    And match response.status == jsonRegisterStore.status
    And assert responseTime < 10000
    And print response

  @S-T02.2 @UnhappyPath @CRUD
  Scenario Outline: Verificar el fallo de la realizacion de pedido de una mascota | Status: <Code> - Colocar un <Description>
    Given path 'store', 'order'
    And header Content-Type = 'application/json'
    And request <JsonPedido>
    When method post
    Then status <Code>
    And assert responseTime < 10000
    And print response
    Examples:
      | Code | JsonPedido                | Description   |
      | 400  | null                      | valor vacio   |
      | 500  | { "id": "a", "petId": 0 } | ID tipo letra |

  @S-T03.1 @HappyPath @Smoke @CRUD
  Scenario: Verificar busqueda de compra por ID
    * def crearPedido = call read('stores.feature@S-T02.1')
    Given path 'store', 'order', jsonRegisterStore.id
    When method get
    Then status 200
    And match response == '#object'
    And match response.id == jsonRegisterStore.id
    And assert responseTime < 10000
    And print response

  @S-T03.2 @UnhappyPath @CRUD
  Scenario Outline: Verificar el fallo al buscar una compra por ID | Status: <Code> - Colocar un <Description>
    Given path 'store', 'order', <Id>
    When method get
    Then status <Code>
    And assert responseTime < 10000
    And print response
    Examples:
      | Code | Id   | Description   |
      | 404  | "a"  | ID tipo letra |
      | 405  | null | valor vacio   |

  @S-T04.1 @HappyPath @CRUD
  Scenario: Verificar la eliminacion de un pedido por ID
    * def crearPedido = call read('stores.feature@S-T02.1')
    Given path 'store', 'order', '11'
    When method delete
    Then status 200
    And match response.message == String(jsonRegisterStore.id)
    And assert responseTime < 10000
    And print response

  @S-T04.2 @UnhappyPath @CRUD
  Scenario Outline: Verificar el fallo al eliminar un pedido por ID | Status: <Code> - Colocar un <Description>
    Given path 'store', 'order', <Id>
    When method delete
    Then status <Code>
    And assert responseTime < 10000
    And print response
    Examples:
      | Code | Id      | Description       |
      | 404  | "@a#$%" | caracter invalido |
      | 405  | null    | valor vacio       |