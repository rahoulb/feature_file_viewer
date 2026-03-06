Feature: Inspection score charts 

  Scenario: Showing charts for scores recorded against inspections

    Given I am a site manager on a site
    And a number of different inspections have been completed over the last six months
    When I log in 
    And I view the inspection score charts 
    Then I should see a chart for each inspection type with the average score for each of the last six months
    And I should not see charts for any inspection types which do not have scores recorded