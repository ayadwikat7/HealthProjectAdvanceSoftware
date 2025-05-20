Feature: Send reminders for upcoming orders and deliveries



  As a chef, I want to get notified of scheduled cooking tasks 
  so that I can prepare meals on time.

  Background:
    Given the system has scheduled orders and tasks for the day

  Scenario: Customer receives a reminder for an upcoming delivery
    Given a customer has a scheduled meal delivery today
    When the delivery time is approaching
    Then the system should send a reminder notification to the customer

  Scenario: Chef receives a reminder for a cooking task
    Given a chef is assigned a task scheduled for today
    When the task time is near
    Then the system should notify the chef with the task details
