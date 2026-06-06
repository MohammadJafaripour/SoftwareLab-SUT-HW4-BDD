@tag
Feature: Calculator Operations

  #   0
  Scenario: add two numbers
    Given Two input values, 1 and 2
    When I add the two values
    Then I expect the result 3

  #  1
  Scenario: Basic Multiplication
    Given Two input values, 6 and 2
    When I choose the operator "*"
    Then I expect the result 12

  # 2
  Scenario Outline: Dynamic Calculator Operations
    Given Two input values, <first> and <second>
    When I choose the operator "<opt>"
    Then I expect the result <result>

    Examples:
      | first | second | opt | result |
      | 6     | 2      | * | 12     |
      | 6     | 2      | /   | 3      |
      | 6     | 2      | ^   | 36     |