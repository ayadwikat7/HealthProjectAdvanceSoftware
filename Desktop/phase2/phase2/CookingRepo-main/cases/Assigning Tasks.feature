@Tag
Feature: Assign tasks to chefs and kitchen staff  
  @TaskAssignment  
  Scenario: Kitchen manager assigns tasks to chefs  
    Given the kitchen manager accesses the task assignment system  
    When they assign tasks based on workload and expertise  
    Then the chefs should receive task assignments with details  

  @Notification  
  Scenario: Chef receives task notification  
    Given a chef has been assigned a cooking task  
    When the system notifies the chef  
    Then they should receive details about the task and expected completion time  

  @TaskReassignment  
  Scenario: Task is reassigned if the chef is unavailable  
    Given a chef is unable to complete their assigned task  
    When the kitchen manager reassigns the task  
    Then another available chef should receive the new assignment  
