@tag
Feature: Custom Meal Requests

@tag1
Scenario: Customer Creates a Custom Meal
Given the customer accesses the meal customization page
When they select ingredients from the available list
Then they should be able to add, remove, or modify ingredients before placing the order

@tag2
Scenario: Ingredient Combination Validation
Given the customer selects ingredients for a custom meal
When the system detects an incompatible or unavailable ingredient combination
Then it should notify the customer and suggest alternative options

@tag3
Scenario: Dietary Restriction Enforcement
Given the customer selects ingredients
When an ingredient violates dietary restrictions (e.g., vegetarian meal with meat)
Then the system should display a warning and prevent order placement until the issue is resolved
@tag4
Scenario: Chef Approves Substitution Successfully
Given the customer selects ingredients for a custom meal
When the system detects an incompatible or unavailable ingredient combination
Then it should notify the customer and suggest alternative options

@tag5
Scenario: Chef Rejects Substitution - Customer Must Revise Selection
Given the customer selects ingredients
When an ingredient violates dietary restrictions (e.g., vegetarian meal with meat)
Then the system should display a warning and prevent order placement until the issue is resolved
