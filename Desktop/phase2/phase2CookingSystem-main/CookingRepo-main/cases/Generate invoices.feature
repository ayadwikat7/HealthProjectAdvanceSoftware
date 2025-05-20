Feature: Generate invoices and track financial reports

  Scenario: Customer receives an invoice after purchase
    Given a customer is logged in
    And a customer has completed a purchase
    When the transaction is confirmed
    Then the system should generate an invoice
    And the invoice should be sent to the customer's email

  Scenario: Admin generates a financial report
    Given a customer is logged in
    And a customer has completed a purchase
    When the transaction is confirmed
    Then the system should generate an invoice
    And I am logged in as a system administrator
    When I select the "Generate Financial Report" option for a specific time period
    Then the system should generate the financial report
    And the report should include revenue details and performance metrics
