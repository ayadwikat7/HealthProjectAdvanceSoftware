Feature: AI-based recipe recommendation

  As a vegan user with limited ingredients and time,
  I want the AI assistant to recommend the best suitable recipe
  So that I can prepare a quick and compatible meal.

  Scenario: AI recommends the best recipe based on dietary restrictions, available ingredients, and time
    Given the user has dietary restrictions: Vegan
    And the user has available ingredients: Tomatoes, basil, pasta
    And the user has only 30 minutes to cook
    When the AI assistant is asked to recommend a recipe
    Then the AI should recommend "Spaghetti with Tomato Sauce"

  Scenario: AI does not recommend a recipe that exceeds the time limit
    Given the user has dietary restrictions: Vegan
    And the user has available ingredients: Tomatoes, basil, pasta
    And the user has only 30 minutes to cook
    When the AI assistant evaluates all recipes
    Then the recipe "Tomato Basil Soup" should not be recommended

  Scenario: AI recommends the fastest matching vegan recipe
    Given the user has dietary restrictions: Vegan
    And the user has available ingredients: basil, pasta
    And the user has only 20 minutes to cook
    When the AI assistant is asked to recommend a recipe
    Then the AI should recommend "Vegan Pesto Pasta"
