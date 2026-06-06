Feature: Advanced Calculator Operations

  Scenario: Basic Multiplication
    Given Advanced inputs 6 and 2
    When I choose the operator "*"
    Then The advanced result should be 12

  Scenario Outline: Dynamic Calculator Operations
    Given Advanced inputs <first> and <second>
    When I choose the operator "<opt>"
    Then The advanced result should be <result>

    Examples:
      | first | second | opt | result |
      | 6     | 2      | * | 12     |
      | -5    | 4      | * | -20    |
      | -3    | -3     | * | 9      |
      | 0     | 8      | * | 0      |
      | 6     | 2      | /   | 3      |
      | 12    | -4     | /   | -3     |
      | -20   | -5     | /   | 4      |
      | 0     | 5      | /   | 0      |
      | 6     | 2      | ^   | 36     |
      | 2     | 5      | ^   | 32     |
      | -3    | 3      | ^   | -27    |
      | -3    | 2      | ^   | 9      |
      | 7     | 0      | ^   | 1      |