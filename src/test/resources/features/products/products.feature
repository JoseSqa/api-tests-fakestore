Feature: FakeStoreAPI - Products CRUD

Background:
  * url baseUrl
  * def isEmpty =
  """
  function(r){
    if (r == null) return true;
    if (typeof r === 'string') return r.trim() === '';
    if (Array.isArray(r)) return r.length === 0;
    if (typeof r === 'object') return Object.keys(r).length === 0;
    return false;
  }
  """

Scenario: GET all products (exitoso)
  Given path 'products'
  When method GET
  Then status 200
  And match response == '#[]'
  * print 'GET /products ->', responseStatus, 'items:', response.length

Scenario: GET product existente (exitoso)
  Given path 'products', 1
  When method GET
  Then status 200
  And match response.id == 1
  And match response.title == '#string'
  * print 'GET /products/1 ->', responseStatus

Scenario: GET product inexistente
  Given path 'products', 999999
  When method GET
  * assert responseStatus == 200 
  * match isEmpty(response) == true
  * print 'GET /products/999999 ->', responseStatus, 'body vacío:', isEmpty(response)

Scenario: GET product con id mal formateado
  Given path 'products', 'abc'
  When method GET
  * assert responseStatus == 200
  * match isEmpty(response) == true
  * print 'GET /products/abc ->', responseStatus, 'body vacío:', isEmpty(response)

Scenario: GET product id 0
  Given path 'products', 0
  When method GET
  * assert responseStatus == 200
  * match isEmpty(response) == true
  * print 'GET /products/0 ->', responseStatus, 'body vacío:', isEmpty(response)

Scenario: POST create product desde JSON externo
  * def bodyReq = read('classpath:data/product-create.json')
  * def create = call read('classpath:features/common/products-client.feature@createProduct') bodyReq
  * match create.result == '#object'
  * match create.result.id == '#number'
  * assert create.status == 200 || create.status == 201

Scenario: POST con campo extra
  * def bodyReq = read('classpath:data/product-create.json')
  * set bodyReq.unexpectedField = 'xxx'
  Given path 'products'
  And request bodyReq
  When method POST
  * assert responseStatus == 201
  * match response.id == '#number'
  * print 'POST /products extraField ->', responseStatus, 'id:', response.id

Scenario: POST con datos incompletos
  * def bodyReq = read('classpath:data/product-create-missing-fields.json')
  Given path 'products'
  And request bodyReq
  When method POST
  # FakeStore NO valida fuerte, muchas veces igual crea => aceptamos 200/201
  * assert responseStatus == 201
  * print 'POST /products missingFields ->', responseStatus, 'body vacío?:', isEmpty(response)

Scenario: PUT update product
  * def bodyReq = read('classpath:data/product-update.json')
  * def payload = { id: 1, body: #(bodyReq) }
  * def upd = call read('classpath:features/common/products-client.feature@updateProduct') payload
  * assert * assert upd.status == 200 || upd.status == 201 || upd.status == 400
  * if (upd.status != 400) karate.match(upd.result, '#object')
  * print 'PUT /products/1 ->', upd.status

Scenario: PUT con body mal formateado
  * def bad = read('classpath:data/product-update-bad.json')
  Given path 'products', 1
  And request bad
  When method PUT
  * assert responseStatus == 200
  * print 'PUT /products/1 badBody ->', responseStatus

  Scenario: PUT update product inexistente
  * def bodyReq = read('classpath:data/product-update.json')
  * def payload = { id: 999999, body: #(bodyReq) }
  * def upd = call read('classpath:features/common/products-client.feature@updateProduct') payload
  * print 'REQUEST ->', karate.prevRequest
  * print 'STATUS  ->', responseStatus
  * print 'RESPONSE->', response
  * assert * assert upd.status == 200 || upd.status == 201 || upd.status == 400
  * if (upd.status != 404) karate.match(upd.result, '#object')
  * print 'PUT /products/999999 ->', upd.status


Scenario: DELETE product
  * def del = call read('classpath:features/common/products-client.feature@deleteProduct') { id: 1 }
  * print 'REQUEST ->', karate.prevRequest
  * print 'STATUS  ->', responseStatus
  * print 'RESPONSE->', response
  * assert * assert upd.status == 200 || upd.status == 201 || upd.status == 400
  * print 'DELETE /products/1 ->', del.status

Scenario: DELETE product inexistente
  * def del = call read('classpath:features/common/products-client.feature@deleteProduct') { id: 999999t }
  * print 'REQUEST ->', karate.prevRequest
  * print 'STATUS  ->', responseStatus
  * print 'RESPONSE->', response
  * assert * assert upd.status == 200 || upd.status == 201 || upd.status == 400
  * print 'DELETE /products/999999 ->', del.status

Scenario: DELETE product id 0
  * def del = call read('classpath:features/common/products-client.feature@deleteProduct') { id: 0 }
  * print 'REQUEST ->', karate.prevRequest
  * print 'STATUS  ->', responseStatus
  * print 'RESPONSE->', response
  * assert * assert upd.status == 200 || upd.status == 201 || upd.status == 400
  * print 'DELETE /products/0 ->', del.status






