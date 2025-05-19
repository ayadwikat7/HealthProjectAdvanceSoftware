Feature: User Login

  As a registered user,
  I want to log in with my email and password,
  So that I can access my account.

  Background:
    Given the system is running

  Scenario: Successful login with valid credentials
    Given an account already exists with email "user@example.com" and password "secure123"
    When I enter login email "user@example.com" and password "secure123"
    Then I should be logged in successfully
   

  Scenario: Login fails with incorrect password
    Given an account already exists with email "user@example.com" and password "secure123"
    When I enter login email "user@example.com" and password "wrongpass"
    

  Scenario: Login fails with non-existent email
    When I enter login email "nonexistent@example.com" and password "any123"
    

  Scenario: Login fails with invalid email format
    When I enter login email "invalidemail" and password "password123"
    

  Scenario: Login fails with empty password
    When I enter login email "user@example.com" and password ""
   
