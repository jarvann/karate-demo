Feature: Sample API test

Background:
  * url 'https://jsonplaceholder.typicode.com'

Scenario: Get a user and check fields
  Given path 'users', 1
  When method GET
  Then status 200
  And match response.id == 1

   Scenario: GET a single post
    Given path 'posts', 1
    When method GET
    Then status 200
    * print 'GET response:', response
    And match response.id == 1

  Scenario: GET posts by userId with query param
    Given path 'posts'
    And param userId = 1
    When method GET
    Then status 200
    * print 'Posts by userId=1:', response
    And match each response[*].userId == 1

  Scenario: POST create a new post
    Given path 'posts'
    And request { title: 'Chee API Test', body: 'This is a test post', userId: 1 }
    When method POST
    Then status 201
    * print 'Created post:', response
    And match response.title == 'Chee API Test'

  Scenario: PUT update an existing post
    Given path 'posts', 1
    And request { id: 1, title: 'Updated Title', body: 'Updated Body', userId: 1 }
    When method PUT
    Then status 200
    * print 'Updated post:', response
    And match response.title == 'Updated Title'

  Scenario: PATCH partially update a post
    Given path 'posts', 1
    And request { title: 'Patched Title' }
    When method PATCH
    Then status 200
    * print 'Patched post:', response
    And match response.title == 'Patched Title'

  Scenario: DELETE a post
    Given path 'posts', 1
    When method DELETE
    Then status 200
    * print 'Deleted post response:', response

    
