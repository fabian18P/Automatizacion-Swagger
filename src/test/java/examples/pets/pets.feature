@Regression @Pet
Feature: Automatizar el backend de PetStore - Sección: Pet

  Background:
    * url apiPetStore
    * def jsonRegisterPet = read('classpath:examples/jsonData/petsData/registerPet.json')
    * def jsonUpdatePet = read('classpath:examples/jsonData/petsData/updatePet.json')

  @P-T01.1 @HappyPath @Smoke @CRUD
  Scenario: Verificar la creación de una mascota
    Given path 'pet'
    And request jsonRegisterPet
    When method post
    Then status 200
    And match response.id == 14
    And match response.name == 'doggie'
    And match response.status == 'available'
    And print response
    * def idPet = response.id
    And assert responseTime < 10000
    And print response

  @P-T01.2 @UnhappyPath @CRUD
  Scenario Outline: Verificar el fallo al crear una mascota | Status: <Code> - Colocar un <Description>
    Given path 'pet'
    And request <JsonUser>
    When method post
    Then status <Code>
    And print response
    And assert responseTime < 10000
    Examples:
      | Code |     JsonUser      | Description   |
      | 415  |       null        | valor vacio   |
      | 500  | [ { "id": "a" } ] | ID tipo letra |

  @P-T02.1 @HappyPath @Smoke
  Scenario: Verificar que se suba una imagen mediante el id de la mascota
    Given path 'pet', jsonRegisterPet.id, 'uploadImage'
    And multipart file file = { read: 'classpath:examples/assets/perro.jpg', filename: 'perro.jpg', contentType: 'image/jpeg' }
    And multipart field additionalMetadata = 'Foto subida'
    When method post
    Then status 200
    And match response.message contains 'perro.jpg'
    And assert responseTime < 10000
    And print response

  @P-T02.2 @UnhappyPath
  Scenario: Verificar el fallo al no enviar una imagen
    Given path 'pet', jsonRegisterPet.id, 'uploadImage'
    And multipart field additionalMetadata = 'Foto subida'
    When method post
    Then status 500
    And assert responseTime < 10000
    And print response

  @P-T03.1 @HappyPath @CRUD
  Scenario: Verificar la actualización de una mascota
    Given path 'pet'
    And request jsonUpdatePet.id = '3'
    And request jsonUpdatePet
    When method put
    Then status 200
    And assert responseTime < 10000
    And print response

  @P-T03.2 @UnhappyPath @CRUD
  Scenario Outline: Verificar el fallo al actualizar una mascota | Status: <Code> - Colocar un <Description>
    Given path 'pet'
    And request <JsonUser>
    When method put
    Then status <Code>
    And assert responseTime < 10000
    And print response
    Examples:
      | Code |     JsonUser       | Description       |
      | 415  |       null         | valor vacio       |
      | 500  | [ { "id": "a" } ]  | ID tipo letra     |

  @P-T04 @HappyPath @Smoke
  Scenario Outline: Verificar el estado de la mascota <estado>
    Given path 'pet/findByStatus'
    And param status = '<estado>'
    When method get
    Then status 200
    And assert responseTime < 10000
    And print response
    Examples:
      | estado    |
      | available |
      | sold      |
      | pending   |

  @P-T05.1 @HappyPath @Smoke @CRUD
  Scenario: Verificar la busqueda de una mascota por su ID
    * def crearMascota = call read('pets.feature@P-T01.1')
    * configure retry = { count: 5, interval: 2000 }
    Given path 'pet/' + jsonRegisterPet.id
    And retry until responseStatus == 200
    When method get
    Then status 200
    And match response.id == jsonRegisterPet.id
    And assert responseTime < 10000
    And print response

  @P-T05.2 @UnhappyPath @CRUD
  Scenario Outline: Verificar el fallo al buscar a una mascota por su ID | Status: <Code> - Colocar un <Description>
    Given path 'pet', <ID>
    When method get
    Then status <Code>
    And assert responseTime < 10000
    Examples:
      | Code | ID | Description |
      | 404  | -1 | ID negativo |
      | 405  | '' | ID vacío    |

  @P-T06.1 @HappyPath @CRUD
  Scenario: Validar eliminar a una mascota por su ID
    * def crearMascota = call read('pets.feature@P-T01.1')
    Given path 'pet/' + jsonRegisterPet.id
    When method delete
    Then status 200
    And match response.message == String(jsonRegisterPet.id)
    And assert responseTime < 10000
    And print response

  @P-T06.2 @UnhappyPath @CRUD
  Scenario Outline: Validar el fallo al eliminar a una mascota por su ID | Status: <Code> - Colocar un <Description>
    Given path 'pet', <ID>
    When method delete
    Then status <Code>
    And assert responseTime < 10000
    And print response
    Examples:
      | Code | ID   | Description     |
      | 404  | 1.1  | Valor flotante  |
      | 405  | null | valor vacio     |