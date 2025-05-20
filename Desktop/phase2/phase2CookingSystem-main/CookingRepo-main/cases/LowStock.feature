Feature: Notify users of low-stock ingredients

  @LowStockAlert
  Scenario: Kitchen manager receives an alert for low-stock ingredients
    Given the kitchen inventory is being monitored
    When an ingredient's stock level falls below the minimum threshold
    Then the system should send a low-stock alert to the kitchen manager

  @ReorderSuggestion
  Scenario: System suggests reordering low-stock ingredients
    Given an ingredient's stock level is low
    When the kitchen manager receives the alert
    Then the system should provide a suggested reorder quantity and supplier details

  @CriticalStockWarning
  Scenario: Urgent notification for critically low stock
    Given an ingredient's stock is critically low
    When the system detects an urgent need for restocking
    Then the system should send a high-priority notification to the kitchen manager
