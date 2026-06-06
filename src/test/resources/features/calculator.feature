@tag
Feature: Calculator

#Scenario: add two numbers
#  Given Two input values, 1 and 2
#  When I add the two values
#  Then I expect the result 3

  # @mohi
  # mitooni scenario ha ra joda joda run koni
  # lazem nist in scenario ro pack koni
Scenario Outline: add two numbers
  Given Two input values, <first> and <second>
  When I add the two values
  Then I expect the result <result>

  Examples:
    | first | second | result |
    | 1     | 12     | 13     |
    | -1    | 6      | 5      |
    | 2     | 2      | 4      |