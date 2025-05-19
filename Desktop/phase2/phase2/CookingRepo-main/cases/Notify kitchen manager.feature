Feature: Notify users of low-stock ingredients

  As a kitchen manager,
  I want to receive alerts when stock levels are low
  So that I can reorder before running out of ingredients

  Scenario: Receive alert when ingredient falls below minimum threshold
    Given the kitchen inventory is being monitored
    When an ingredient's stock level falls below the minimum threshold
    Then the system should send a low-stock alert to the kitchen manager

  Scenario: Suggest reorder quantity and supplier details when alert is triggered
    Given an ingredient's stock level is low
    When the kitchen manager receives the alert
    Then the system should provide a suggested reorder quantity and supplier details

  Scenario: Receive urgent alert when stock level is critically low
    Given an ingredient's stock is critically low
    When the system detects an urgent need for restocking
    Then the system should send a high-priority notification to the kitchen manager
