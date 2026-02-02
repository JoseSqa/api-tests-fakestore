Feature: Products Client

Background:
  * url baseUrl

Scenario: createProduct
  * def body = __arg
  Given path 'products'
  And request body
  When method POST
  * assert responseStatus == 200 || responseStatus == 201
  * def result = response
  * def status = responseStatus

Scenario: updateProduct
  * def data = __arg
  Given path 'products', data.id
  And request data.body
  When method PUT
  * def result = response
  * def status = responseStatus

Scenario: deleteProduct
  * def data = __arg
  Given path 'products', data.id
  When method DELETE
  * def result = response
  * def status = responseStatus