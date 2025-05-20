@tag
Feature: Suggest Ingredient Substitutions Based on Dietary Restrictions
I want the system to suggest alternative ingredients when needed.
@tag1
Scenario: Customer Receives Ingredient Substitutions
Given a customer selects ingredients for their meal
When an ingredient is unavailable or does not fit their dietary restrictions
Then the system should suggest suitable alternative ingredients

@tag2
Scenario: Chef approves a substitution based on dietary restrictions
  Given a customer selects ingredients for their meal
  When an ingredient is unavailable or does not fit their dietary restrictions
  Then the system should suggest suitable alternative ingredients
  Given an ingredient substitution has been suggested
  When the chef receives an alert about the substitution
  Then the chef should be able to approve or adjust the final recipe


@tag3
Scenario: System Automatically Applies Safe Substitutions
Given an ingredient is unavailable and a pre-approved substitution exists
When the system detects a compatible replacement
Then the system should automatically apply the substitution and notify the customer