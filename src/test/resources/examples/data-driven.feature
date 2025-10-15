Feature: Data-driven API tests using CSV

  Background:
    * url 'https://jsonplaceholder.typicode.com'

  Scenario Outline: Verify user by ID and name from CSV
    Given path 'users', <id>
    When method get
    Then status 200
    And match response.name == '<name>'

    Examples:
      | read('classpath:data/users.csv') |

