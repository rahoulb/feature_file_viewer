Feature: Materials Requests

  @javascript @background_jobs
  Scenario: Operative requests materials 
    Given I am an operative working for a subcontractor at a site 
    And the site has site managers and company officers working there
    And the site has many subcontractors working there
    And there are several materials requests outstanding
    When I log in
    And I navigate to the site 
    And I navigate to the materials requests page 
    Then I should only see materials requests made by this subcontractor
    When I search for materials requests 
    Then I should see any matching requested items made by this subcontractor but none made by others
    When I request materials
    And I enter the description, quantity, notes and attach photos and documents for several items that we require 
    And I submit the request 
    Then I should see my request on the list of materials requests 
    And the company officers should receive a notification that the materials have been requested

  @javascript @background_jobs
  Scenario: Staff member requests materials
    Given I am a staff member working at a site 
    And the site has site managers and company officers working there
    And the site has many subcontractors working there
    And there are several materials requests outstanding
    When I log in
    And I navigate to the site 
    And I navigate to the materials requests page 
    Then I should see all materials requests
    When I search for materials requests 
    Then I should see any matching requested items made by the site owners and all subcontractors
    When I request materials
    And I enter the description, quantity, notes and attach photos and documents for several items that we require 
    And I submit the request 
    Then I should see my request on the list of materials requests 
    And the company officers should receive a notification that the materials have been requested

  @javascript @background_jobs
  Scenario: Company officer processes a materials request 
    Given I am a company officer working at a site 
    And a materials request has been submitted
    When I click the link in the notification email 
    And I log in
    Then I should see the requested items
    When I process each requested item, recording the quantity ordered, the supplier and adding order notes
    Then each item should be marked as ordered 
    When I mark the request as ordered 
    Then the materials request should be marked as ordered on the list of materials requests
    And the original requester should receive a notification that the items have been ordered

  @javascript @background_jobs
  Scenario: Company officer cancels all items on a materials request
    Given I am a company officer working at a site 
    And a materials request has been submitted
    When I click the link in the notification email 
    And I log in
    Then I should see the requested items
    When I cancel the request, entering a reason for the cancellation 
    Then the materials request should be removed from the list of materials requests 
    And the original requester should receive a notification that the request was cancelled

  @javascript @background_jobs
  Scenario: Company officer cancels some items requested
    Given I am a company officer working at a site 
    And a materials request has been submitted
    When I click the link in the notification email 
    And I log in
    Then I should see the requested items
    When I process some of the requested items and cancel some others, with a reason for cancellation
    Then each item should be marked as ordered or cancelled
    When I mark the request as ordered 
    Then the materials request should be marked as ordered on the list of materials requests
    And the original requester should receive a notification detailing which items were ordered and which were cancelled

  @javascript @background_jobs
  Scenario: Company officer schedules single delivery 
    Given I am a company officer working at a site 
    And a materials request for a single item has been ordered
    When I log in
    And I navigate to the site 
    And I navigate to the materials request page 
    And I open the ordered materials request
    Then I should see the details of the ordered item
    When I add a delivery for the ordered item, recording the delivery date 
    Then a delivery should be scheduled for the single item, with the full quantity, on the scheduled date 
    And the materials request should be marked as awaiting delivery
    And the original requester and the site managers should receive a notification with details of the request and the scheduled delivery 

  @javascript @background_jobs
  Scenario: Company officer schedules multiple deliveries
    Given I am a company officer working at a site 
    And a materials request for multiple items has been ordered
    When I log in
    And I navigate to the site 
    And I navigate to the materials request page 
    And I open the ordered materials request
    Then I should see the details of the ordered items
    When I add deliveries for each ordered item, recording the delivery dates and quantities to be delivered
    Then deliveries should be scheduled for each item with the quantities expected and the scheduled dates
    And the materials request should be marked as awaiting delivery
    And the original requester and the site managers should receive a single notification with details of the request and each scheduled delivery

  @javascript @background_jobs
  Scenario: Company officer reschedules some deliveries
    Given I am a company officer working at a site 
    And a materials request for multiple items has some deliveries scheduled
    When I log in
    And I navigate to the site 
    And I navigate to the materials request page 
    And I open the scheduled materials request
    Then I should see the details of the ordered items with their scheduled deliveries
    When I update the delivery dates for some of the deliveries
    Then those deliveries should be rescheduled 
    And the materials request should be marked as awaiting delivery
    And the original requester and the site managers should receive a single notification with details of the request and each scheduled delivery

  @javascript @background_jobs
  Scenario: Company officer marks deliveries as cancelled 
    Given I am a company officer working at a site 
    And a materials request for multiple items has some deliveries scheduled
    When I log in
    And I navigate to the site 
    And I navigate to the materials request page 
    And I open the scheduled materials request
    Then I should see the details of the ordered items with their scheduled deliveries
    When I mark some, but not all, of the deliveries as cancelled, providing a reason for the cancellation
    Then those deliveries should be cancelled
    And the materials request should be marked as awaiting delivery
    And the original requester and the site managers should receive a single notification with details of the request and each scheduled and cancelled delivery

  @javascript @background_jobs
  Scenario: Site Manager receives a single delivery 
    Given I am a site manager working at a site 
    And a materials request for a single item has a delivery scheduled 
    When I log in 
    And I navigate to the site 
    And I navigate to the materials request page
    And I open the scheduled materials request
    Then I should see the details of the ordered item with its scheduled delivery 
    When I select Record Delivery
    And I record the quantity received, add some notes, take photos and attach documents 
    Then the delivery should be marked as delivered 
    And the materials request should be marked as closed 
    And the original requester and the company officers should receive a notification with the details of the request and the delivery 

  @javascript @background_jobs
  Scenario: Site Manager receives one of many deliveries
    Given I am a site manager working at a site 
    And a materials request for a single item has multiple deliveries scheduled
    When I log in 
    And I navigate to the site 
    And I navigate to the materials request page
    And I open the scheduled materials request
    Then I should see the details of the ordered item with its scheduled deliveries
    When I select Record Delivery against the first scheduled delivery
    And I record the quantity received, add some notes, take photos and attach documents 
    Then the first delivery should be marked as delivered 
    And the materials request should remain as awaiting delivery
    And the original requester and the company officers should receive a notification with the details of the request and the delivery 

  @javascript @background_jobs
  Scenario: Site Manager receives the last of many deliveries
    Given I am a site manager working at a site 
    And a materials request for a single item has multiple deliveries scheduled with all except one delivery completed
    When I log in 
    And I navigate to the site 
    And I navigate to the materials request page
    And I open the scheduled materials request
    Then I should see the details of the ordered item with its scheduled deliveries
    When I select Record Delivery against the final scheduled delivery
    And I record the quantity received, add some notes, take photos and attach documents 
    Then the final delivery should be marked as delivered 
    And the materials request should be marked as closed
    And the original requester and the company officers should receive a notification with the details of the request and the delivery 

  @javascript @background_jobs
  Scenario: Site Manager records an issue against a delivery
    Given I am a site manager working at a site 
    And a materials request for a single item has multiple deliveries scheduled
    When I log in 
    And I navigate to the site 
    And I navigate to the materials request page
    And I open the scheduled materials request
    Then I should see the details of the ordered item with its scheduled deliveries
    When I select Record Delivery against the first scheduled delivery
    And I record that issues were found, with the actual quantity received, notes, photos and documents recorded
    Then the first delivery should be marked as delivered with issues 
    And the materials request should remain as awaiting delivery
    And the original requester and the company officers should receive a notification with the details of the request and the delivery 

  @javascript @background_jobs
  Scenario: Site Manager rejects a delivery
    Given I am a site manager working at a site 
    And a materials request for a single item has multiple deliveries scheduled
    When I log in 
    And I navigate to the site 
    And I navigate to the materials request page
    And I open the scheduled materials request
    Then I should see the details of the ordered item with its scheduled deliveries
    When I select Reject Delivery against the first scheduled delivery
    And I record the reason that the delivery was rejected with notes, photos and documents recorded
    Then the first delivery should be marked as rejected
    And the materials request should remain as awaiting delivery
    And the original requester and the company officers should receive a notification with the details of the request and the delivery 
