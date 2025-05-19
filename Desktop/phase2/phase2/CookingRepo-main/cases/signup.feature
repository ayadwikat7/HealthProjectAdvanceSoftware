Feature: User Signup

  Background:
    Given the system is running

  Scenario: Successful signup
    When I enter signup details with email "newuser@example.com" and password "secure123"
    Then the account should be created successfully
    

  Scenario: Email already exists
    Given an account already exists with email "user@example.com"
    When I enter signup details with email "user@example.com" and password "newpass123"
    

  Scenario: Invalid email format
    When I enter signup details with email "invalidemail" and password "validpass"
   

  Scenario: Password too short
    When I enter signup details with email "user@example.com" and password "123"
   
