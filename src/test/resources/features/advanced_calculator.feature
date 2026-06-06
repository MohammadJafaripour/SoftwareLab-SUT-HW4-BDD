Feature: Advanced Calculator Operations

  #   (Normal Scenario)
  Scenario: Basic Multiplication
    Given Advanced inputs 6 and 2
    When I choose the operator "*"
    Then The advanced result should be 12

  #   (Scenario Outline)
  Scenario Outline: Dynamic Calculator Operations
    Given Advanced inputs <first> and <second>
    When I choose the operator "<opt>"
    Then The advanced result should be <result>

    Examples:
      | first | second | opt | result |
      | 6     | 2      | * | 12     |
      | 6     | 2      | /   | 3      |
      | 6     | 2      | ^   | 36     |