@Tag
Feature: Send reminders for upcoming orders and deliveries  
  @CustomerReminder  
  Scenario: Customer receives a reminder for an upcoming delivery  
    Given a customer has scheduled a meal delivery  
    When the delivery time is approaching  
    Then the system should send a reminder notification to the customer  

  @ChefNotification  
  Scenario: Chef gets notified of a scheduled cooking task  
    Given a chef has been assigned a meal preparation task  
    When the scheduled cooking time is near  
    Then the system should send a notification with task details  

  @MissedNotification  
  Scenario: Customer misses the delivery notification  
    Given a customer did not acknowledge the first reminder  
    When the delivery time is very close  
    Then the system should send a follow-up reminder to the custome