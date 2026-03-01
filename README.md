# Automatización de Pruebas — Swagger PetStore API

Proyecto de pruebas automatizadas desarrollado con el framework [Karate](https://karatelabs.github.io/karate/), orientado a la validación funcional de los endpoints expuestos en [Swagger PetStore](https://petstore.swagger.io/#/). Las pruebas cubren los módulos de **Pet**, **Store** y **User**, incluyendo escenarios de camino feliz (*Happy Path*) y caminos alternos (*Unhappy Path*).

---

> **Nota de Ejecución**
> Se recomienda no utilizar el comando `mvn test` de forma global debido a la latencia de la API pública y a problemas de consistencia eventual en el entorno de Swagger. Para obtener resultados confiables, se sugiere ejecutar los *Runners* de forma individual.

---

## Requisitos Previos

Antes de ejecutar las pruebas, asegúrese de contar con el siguiente software instalado y correctamente configurado:

- **Java 17** — El proyecto está configurado para esta versión del JDK.
- **Apache Maven** — Utilizado para la gestión de dependencias y ejecución de pruebas.

**Variables de entorno requeridas:**

| Variable    | Descripción                                     |
|:------------|:------------------------------------------------|
| `JAVA_HOME` | Ruta al directorio de instalación del JDK 17    |
| `M2_HOME`   | Ruta al directorio de instalación de Maven      |
| `Path`      | Debe incluir las carpetas `bin` de Java y Maven |

---

## Ejecución de las Pruebas

Todos los comandos deben ejecutarse desde la raíz del proyecto utilizando **Git Bash** o cualquier terminal compatible con Maven.

### Sistema de Tags

El proyecto utiliza un sistema de tags que permite filtrar y ejecutar escenarios de forma granular:

| Tag             | Descripción                                                                 |
|:----------------|:----------------------------------------------------------------------------|
| `@Regression`   | Agrupa todos los escenarios de regresión del proyecto                       |
| `@Smoke`        | Escenarios críticos que validan el funcionamiento básico del sistema        |
| `@CRUD`         | Escenarios que involucran operaciones de creación, lectura, actualización o eliminación |
| `@HappyPath`    | Escenarios con datos válidos que verifican el comportamiento esperado       |
| `@UnhappyPath`  | Escenarios con datos inválidos que verifican el manejo de errores           |
| `@Pet`          | Todos los escenarios del módulo Pet                                         |
| `@Store`        | Todos los escenarios del módulo Store                                       |
| `@User`         | Todos los escenarios del módulo User                                        |

**Ejemplos de ejecución por tipo de tag:**

```bash
# Ejecutar solo pruebas de humo
mvn clean test -Dtest=PetsRunner -Dkarate.options="--tags @Smoke" -Dkarate.env=dev

# Ejecutar solo operaciones CRUD
mvn clean test -Dtest=UsersRunner -Dkarate.options="--tags @CRUD" -Dkarate.env=dev

# Ejecutar solo caminos felices
mvn clean test -Dtest=StoresRunner -Dkarate.options="--tags @HappyPath" -Dkarate.env=dev

# Ejecutar solo caminos alternos
mvn clean test -Dtest=PetsRunner -Dkarate.options="--tags @UnhappyPath" -Dkarate.env=dev
```

---

## Módulos Automatizados

### 1. Pet

Ejecutar todos los escenarios del módulo:

```bash
mvn clean test -Dtest=PetsRunner -Dkarate.options="--tags @Pet" -Dkarate.env=dev
```

Para ejecutar un escenario específico, utilizar el código de cada método:

```bash
mvn clean test -Dtest=PetsRunner -Dkarate.options="--tags @P-T01.1" -Dkarate.env=dev
```

| Código       | Método   | Endpoint                   | Descripción                      | Tags                                        |
|:-------------|:--------:|:---------------------------|:---------------------------------|:--------------------------------------------|
| **P-T01.1**  | `POST`   | `/pet`                     | Agregar una nueva mascota        | `@HappyPath` `@Smoke` `@CRUD`               |
| **P-T01.2**  | `POST`   | `/pet`                     | Fallo al agregar una mascota     | `@UnhappyPath` `@CRUD`                      |
| **P-T02.1**  | `POST`   | `/pet/{petId}/uploadImage` | Subir imagen de mascota          | `@HappyPath` `@Smoke`                       |
| **P-T02.2**  | `POST`   | `/pet/{petId}/uploadImage` | Fallo al subir imagen            | `@UnhappyPath`                              |
| **P-T03.1**  | `PUT`    | `/pet`                     | Actualizar una mascota existente | `@HappyPath` `@CRUD`                        |
| **P-T03.2**  | `PUT`    | `/pet`                     | Fallo al actualizar una mascota  | `@UnhappyPath` `@CRUD`                      |
| **P-T04**    | `GET`    | `/pet/findByStatus`        | Buscar mascotas por estado       | `@HappyPath` `@Smoke`                       |
| **P-T05.1**  | `GET`    | `/pet/{petId}`             | Buscar mascota por ID            | `@HappyPath` `@Smoke` `@CRUD`               |
| **P-T05.2**  | `GET`    | `/pet/{petId}`             | Fallo al buscar mascota por ID   | `@UnhappyPath` `@CRUD`                      |
| **P-T06.1**  | `DELETE` | `/pet/{petId}`             | Eliminar una mascota             | `@HappyPath` `@CRUD`                        |
| **P-T06.2**  | `DELETE` | `/pet/{petId}`             | Fallo al eliminar una mascota    | `@UnhappyPath` `@CRUD`                      |

---

### 2. Store

Ejecutar todos los escenarios del módulo:

```bash
mvn clean test -Dtest=StoresRunner -Dkarate.options="--tags @Store" -Dkarate.env=dev
```

Para ejecutar un escenario específico, utilizar el código de cada método:

```bash
mvn clean test -Dtest=StoresRunner -Dkarate.options="--tags @S-T02.1" -Dkarate.env=dev
```

| Código      | Método   | Endpoint                 | Descripción                       | Tags                                        |
|:------------|:--------:|:-------------------------|:----------------------------------|:--------------------------------------------|
| **S-T01.1** | `GET`    | `/store/inventory`       | Obtener inventario por estado     | `@HappyPath` `@Smoke`                       |
| **S-T02.1** | `POST`   | `/store/order`           | Registrar una orden de compra     | `@HappyPath` `@Smoke` `@CRUD`               |
| **S-T02.2** | `POST`   | `/store/order`           | Fallo al registrar una orden      | `@UnhappyPath` `@CRUD`                      |
| **S-T03.1** | `GET`    | `/store/order/{orderId}` | Buscar orden por ID               | `@HappyPath` `@Smoke` `@CRUD`               |
| **S-T03.2** | `GET`    | `/store/order/{orderId}` | Fallo al buscar orden por ID      | `@UnhappyPath` `@CRUD`                      |
| **S-T04.1** | `DELETE` | `/store/order/{orderId}` | Eliminar orden por ID             | `@HappyPath` `@CRUD`                        |
| **S-T04.2** | `DELETE` | `/store/order/{orderId}` | Fallo al eliminar orden por ID    | `@UnhappyPath` `@CRUD`                      |

---

### 3. User

Ejecutar todos los escenarios del módulo:

```bash
mvn clean test -Dtest=UsersRunner -Dkarate.options="--tags @User" -Dkarate.env=dev
```

Para ejecutar un escenario específico, utilizar el código de cada método:

```bash
mvn clean test -Dtest=UsersRunner -Dkarate.options="--tags @U-T05" -Dkarate.env=dev
```

| Código      | Método   | Endpoint                | Descripción                              | Tags                                        |
|:------------|:--------:|:------------------------|:-----------------------------------------|:--------------------------------------------|
| **U-T01.1** | `POST`   | `/user/createWithList`  | Crear usuarios mediante una lista        | `@HappyPath` `@Smoke` `@CRUD`               |
| **U-T01.2** | `POST`   | `/user/createWithList`  | Fallo al crear usuarios mediante lista   | `@UnhappyPath` `@CRUD`                      |
| **U-T02.1** | `GET`    | `/user/{username}`      | Buscar usuario por nombre                | `@HappyPath` `@Smoke` `@CRUD`               |
| **U-T02.2** | `GET`    | `/user/{username}`      | Fallo al buscar usuario por nombre       | `@UnhappyPath` `@CRUD`                      |
| **U-T03.1** | `PUT`    | `/user/{username}`      | Actualizar datos de usuario              | `@HappyPath` `@CRUD`                        |
| **U-T03.2** | `PUT`    | `/user/{username}`      | Fallo al actualizar datos de usuario     | `@UnhappyPath` `@CRUD`                      |
| **U-T04.1** | `DELETE` | `/user/{username}`      | Eliminar usuario                         | `@HappyPath` `@CRUD`                        |
| **U-T04.2** | `DELETE` | `/user/{username}`      | Fallo al eliminar usuario                | `@UnhappyPath` `@CRUD`                      |
| **U-T05**   | `GET`    | `/user/login`           | Iniciar sesión en el sistema             | `@HappyPath` `@Smoke`                       |
| **U-T06**   | `GET`    | `/user/logout`          | Cerrar sesión del usuario actual         | `@HappyPath` `@Smoke`                       |
| **U-T07.1** | `POST`   | `/user/createWithArray` | Crear usuarios mediante un array         | `@HappyPath` `@CRUD`                        |
| **U-T07.2** | `POST`   | `/user/createWithArray` | Fallo al crear usuarios mediante array   | `@UnhappyPath` `@CRUD`                      |
| **U-T08.1** | `POST`   | `/user`                 | Crear un usuario individual              | `@HappyPath` `@Smoke` `@CRUD`               |
| **U-T08.2** | `POST`   | `/user`                 | Fallo al crear un usuario individual     | `@UnhappyPath` `@CRUD`                      |