@dietary
Feature: Store dietary preferences and allergies
  

  @customer_input
  Scenario: Customer inputs dietary preferences and allergies
    Given a customer is logged into the system
    And the customer navigates to the dietary preferences section
    When the customer enters their dietary preferences and allergies
    And saves the preferences
    Then the system stores the preferences successfully
    And the system confirms the preferences are saved

  @chef_view
  Scenario: Chef views customer dietary preferences
    Given a chef is logged into the system
    And the chef navigates to the customer preferences section
    When the chef selects a customer order
    Then the chef can view the customer's dietary preferences and allergies

  @preference_recommendation
  Scenario: System recommends meals based on dietary preferences
    Given a customer has dietary preferences and allergies stored in the system
    When the customer browses the meal recommendations
    Then the system suggests meals that match the customer's dietary preferences
    And does not suggest meals containing allergens
