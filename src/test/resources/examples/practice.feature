@karate
Feature: Practice API Tests with Free Public APIs

  # 1. Postman Echo
  Scenario: Echo a GET request
    Given url 'https://postman-echo.com/get?foo=bar'
    When method GET
    Then status 200
    And match response.args.foo == 'bar'
    * print 'Echo GET:', response

  # 2. Echo a POST request
Scenario: Echo a POST request
  Given url 'https://postman-echo.com/post'
  And request { message: 'Hello Karate' }
  When method POST
  Then status 200
  And match response.data.message == 'Hello Karate'
  * print 'Echo POST:', response


  # 3. Dog CEO API
  Scenario: Get all dog breeds
    Given url 'https://dog.ceo/api/breeds/list/all'
    When method GET
    Then status 200
    And match response.status == 'success'
    * print 'Dog breeds:', response.message

  # 4. Get a random pug image
Scenario: Get a random pug image
  Given url 'https://dog.ceo/api/breed/pug/images/random'
  When method GET
  Then status 200
  And match response.status == 'success'
  * print 'Random pug image:', response.message






