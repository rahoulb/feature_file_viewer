# Materials Requests

*Auto-generated from feature spec*

## Operative requests materials

**Given **I am an operative working for a subcontractor at a site

**And **the site has site managers and company officers working there

**And **the site has many subcontractors working there

**And **there are several materials requests outstanding

**When **I log in

![I log in](001.png)

**And **I navigate to the site

![I navigate to the site](002.png)

**And **I navigate to the materials requests page

![I navigate to the materials requests page](003.png)

**Then **I should only see materials requests made by this subcontractor

![I should only see materials requests made by this subcontractor](004.png)

**When **I search for materials requests

![I search for materials requests](005.png)

**Then **I should see any matching requested items made by this subcontractor but none made by others

![I should see any matching requested items made by this subcontractor but none made by others](006.png)

**When **I request materials

![I request materials](007.png)

**And **I enter the description, quantity, notes and attach photos and documents for several items that we require

![I enter the description, quantity, notes and attach photos and documents for several items that we require](008.png)

**And **I submit the request

![I submit the request](009.png)

**Then **I should see my request on the list of materials requests

![I should see my request on the list of materials requests](010.png)

**And **the company officers should receive a notification that the materials have been requested

![the company officers should receive a notification that the materials have been requested](011.png)

## Staff member requests materials

**Given **I am a staff member working at a site

**And **the site has site managers and company officers working there

**And **the site has many subcontractors working there

**And **there are several materials requests outstanding

**When **I log in

![I log in](012.png)

**And **I navigate to the site

![I navigate to the site](013.png)

**And **I navigate to the materials requests page

![I navigate to the materials requests page](014.png)

**Then **I should see all materials requests

![I should see all materials requests](015.png)

**When **I search for materials requests

![I search for materials requests](016.png)

**Then **I should see any matching requested items made by the site owners and all subcontractors

![I should see any matching requested items made by the site owners and all subcontractors](017.png)

**When **I request materials

![I request materials](018.png)

**And **I enter the description, quantity, notes and attach photos and documents for several items that we require

![I enter the description, quantity, notes and attach photos and documents for several items that we require](019.png)

**And **I submit the request

![I submit the request](020.png)

**Then **I should see my request on the list of materials requests

![I should see my request on the list of materials requests](021.png)

**And **the company officers should receive a notification that the materials have been requested

![the company officers should receive a notification that the materials have been requested](022.png)

## Company officer processes a materials request

**Given **I am a company officer working at a site

**And **a materials request has been submitted

**When **I click the link in the notification email

![I click the link in the notification email](023.png)

**And **I log in

![I log in](024.png)

**Then **I should see the requested items

![I should see the requested items](025.png)

**When **I process each requested item, recording the quantity ordered, the supplier and adding order notes

![I process each requested item, recording the quantity ordered, the supplier and adding order notes](026.png)

**Then **each item should be marked as ordered

![each item should be marked as ordered](027.png)

**When **I mark the request as ordered

![I mark the request as ordered](028.png)

**Then **the materials request should be marked as ordered on the list of materials requests

![the materials request should be marked as ordered on the list of materials requests](029.png)

**And **the original requester should receive a notification that the items have been ordered

![the original requester should receive a notification that the items have been ordered](030.png)

## Company officer cancels all items on a materials request

**Given **I am a company officer working at a site

**And **a materials request has been submitted

**When **I click the link in the notification email

![I click the link in the notification email](031.png)

**And **I log in

![I log in](032.png)

**Then **I should see the requested items

![I should see the requested items](033.png)

**When **I cancel the request, entering a reason for the cancellation

![I cancel the request, entering a reason for the cancellation](034.png)

**Then **the materials request should be removed from the list of materials requests

![the materials request should be removed from the list of materials requests](035.png)

**And **the original requester should receive a notification that the request was cancelled

![the original requester should receive a notification that the request was cancelled](036.png)

## Company officer cancels some items requested

**Given **I am a company officer working at a site

**And **a materials request has been submitted

**When **I click the link in the notification email

![I click the link in the notification email](037.png)

**And **I log in

![I log in](038.png)

**Then **I should see the requested items

![I should see the requested items](039.png)

**When **I process some of the requested items and cancel some others, with a reason for cancellation

![I process some of the requested items and cancel some others, with a reason for cancellation](040.png)

**Then **each item should be marked as ordered or cancelled

![each item should be marked as ordered or cancelled](041.png)

**When **I mark the request as ordered

![I mark the request as ordered](042.png)

**Then **the materials request should be marked as ordered on the list of materials requests

![the materials request should be marked as ordered on the list of materials requests](043.png)

**And **the original requester should receive a notification detailing which items were ordered and which were cancelled

![the original requester should receive a notification detailing which items were ordered and which were cancelled](044.png)

## Company officer schedules single delivery

**Given **I am a company officer working at a site

**And **a materials request for a single item has been ordered

**When **I log in

![I log in](045.png)

**And **I navigate to the site

![I navigate to the site](046.png)

**And **I navigate to the materials request page

![I navigate to the materials request page](047.png)

**And **I open the ordered materials request

![I open the ordered materials request](048.png)

**Then **I should see the details of the ordered item

![I should see the details of the ordered item](049.png)

**When **I add a delivery for the ordered item, recording the delivery date

![I add a delivery for the ordered item, recording the delivery date](050.png)

**Then **a delivery should be scheduled for the single item, with the full quantity, on the scheduled date

![a delivery should be scheduled for the single item, with the full quantity, on the scheduled date](051.png)

**And **the materials request should be marked as awaiting delivery

![the materials request should be marked as awaiting delivery](052.png)

**And **the original requester and the site managers should receive a notification with details of the request and the scheduled delivery

![the original requester and the site managers should receive a notification with details of the request and the scheduled delivery](053.png)

## Company officer schedules multiple deliveries

**Given **I am a company officer working at a site

**And **a materials request for multiple items has been ordered

**When **I log in

![I log in](054.png)

**And **I navigate to the site

![I navigate to the site](055.png)

**And **I navigate to the materials request page

![I navigate to the materials request page](056.png)

**And **I open the ordered materials request

![I open the ordered materials request](057.png)

**Then **I should see the details of the ordered items

![I should see the details of the ordered items](058.png)

**When **I add deliveries for each ordered item, recording the delivery dates and quantities to be delivered

![I add deliveries for each ordered item, recording the delivery dates and quantities to be delivered](059.png)

**Then **deliveries should be scheduled for each item with the quantities expected and the scheduled dates

![deliveries should be scheduled for each item with the quantities expected and the scheduled dates](060.png)

**And **the materials request should be marked as awaiting delivery

![the materials request should be marked as awaiting delivery](061.png)

**And **the original requester and the site managers should receive a single notification with details of the request and each scheduled delivery

![the original requester and the site managers should receive a single notification with details of the request and each scheduled delivery](062.png)

## Company officer reschedules some deliveries

**Given **I am a company officer working at a site

**And **a materials request for multiple items has some deliveries scheduled

**When **I log in

![I log in](063.png)

**And **I navigate to the site

![I navigate to the site](064.png)

**And **I navigate to the materials request page

![I navigate to the materials request page](065.png)

**And **I open the scheduled materials request

![I open the scheduled materials request](066.png)

**Then **I should see the details of the ordered items with their scheduled deliveries

![I should see the details of the ordered items with their scheduled deliveries](067.png)

**When **I update the delivery dates for some of the deliveries

![I update the delivery dates for some of the deliveries](068.png)

**Then **those deliveries should be rescheduled

![those deliveries should be rescheduled](069.png)

**And **the materials request should be marked as awaiting delivery

![the materials request should be marked as awaiting delivery](070.png)

**And **the original requester and the site managers should receive a single notification with details of the request and each scheduled delivery

![the original requester and the site managers should receive a single notification with details of the request and each scheduled delivery](071.png)

## Company officer marks deliveries as cancelled

**Given **I am a company officer working at a site

**And **a materials request for multiple items has some deliveries scheduled

**When **I log in

![I log in](072.png)

**And **I navigate to the site

![I navigate to the site](073.png)

**And **I navigate to the materials request page

![I navigate to the materials request page](074.png)

**And **I open the scheduled materials request

![I open the scheduled materials request](075.png)

**Then **I should see the details of the ordered items with their scheduled deliveries

![I should see the details of the ordered items with their scheduled deliveries](076.png)

**When **I mark some, but not all, of the deliveries as cancelled, providing a reason for the cancellation

![I mark some, but not all, of the deliveries as cancelled, providing a reason for the cancellation](077.png)

**Then **those deliveries should be cancelled

![those deliveries should be cancelled](078.png)

**And **the materials request should be marked as awaiting delivery

![the materials request should be marked as awaiting delivery](079.png)

**And **the original requester and the site managers should receive a single notification with details of the request and each scheduled and cancelled delivery

![the original requester and the site managers should receive a single notification with details of the request and each scheduled and cancelled delivery](080.png)

## Site Manager receives a single delivery

**Given **I am a site manager working at a site

**And **a materials request for a single item has a delivery scheduled

**When **I log in

![I log in](081.png)

**And **I navigate to the site

![I navigate to the site](082.png)

**And **I navigate to the materials request page

![I navigate to the materials request page](083.png)

**And **I open the scheduled materials request

![I open the scheduled materials request](084.png)

**Then **I should see the details of the ordered item with its scheduled delivery

![I should see the details of the ordered item with its scheduled delivery](085.png)

**When **I select Record Delivery

![I select Record Delivery](086.png)

**And **I record the quantity received, add some notes, take photos and attach documents

![I record the quantity received, add some notes, take photos and attach documents](087.png)

**Then **the delivery should be marked as delivered

![the delivery should be marked as delivered](088.png)

**And **the materials request should be marked as closed

![the materials request should be marked as closed](089.png)

**And **the original requester and the company officers should receive a notification with the details of the request and the delivery

![the original requester and the company officers should receive a notification with the details of the request and the delivery](090.png)

## Site Manager receives one of many deliveries

**Given **I am a site manager working at a site

**And **a materials request for a single item has multiple deliveries scheduled

**When **I log in

![I log in](091.png)

**And **I navigate to the site

![I navigate to the site](092.png)

**And **I navigate to the materials request page

![I navigate to the materials request page](093.png)

**And **I open the scheduled materials request

![I open the scheduled materials request](094.png)

**Then **I should see the details of the ordered item with its scheduled deliveries

![I should see the details of the ordered item with its scheduled deliveries](095.png)

**When **I select Record Delivery against the first scheduled delivery

![I select Record Delivery against the first scheduled delivery](096.png)

**And **I record the quantity received, add some notes, take photos and attach documents

![I record the quantity received, add some notes, take photos and attach documents](097.png)

**Then **the first delivery should be marked as delivered

![the first delivery should be marked as delivered](098.png)

**And **the materials request should remain as awaiting delivery

![the materials request should remain as awaiting delivery](099.png)

**And **the original requester and the company officers should receive a notification with the details of the request and the delivery

![the original requester and the company officers should receive a notification with the details of the request and the delivery](100.png)

## Site Manager receives the last of many deliveries

**Given **I am a site manager working at a site

**And **a materials request for a single item has multiple deliveries scheduled with all except one delivery completed

**When **I log in

![I log in](101.png)

**And **I navigate to the site

![I navigate to the site](102.png)

**And **I navigate to the materials request page

![I navigate to the materials request page](103.png)

**And **I open the scheduled materials request

![I open the scheduled materials request](104.png)

**Then **I should see the details of the ordered item with its scheduled deliveries

![I should see the details of the ordered item with its scheduled deliveries](105.png)

**When **I select Record Delivery against the final scheduled delivery

![I select Record Delivery against the final scheduled delivery](106.png)

**And **I record the quantity received, add some notes, take photos and attach documents

![I record the quantity received, add some notes, take photos and attach documents](107.png)

**Then **the final delivery should be marked as delivered

![the final delivery should be marked as delivered](108.png)

**And **the materials request should be marked as closed

![the materials request should be marked as closed](109.png)

**And **the original requester and the company officers should receive a notification with the details of the request and the delivery

![the original requester and the company officers should receive a notification with the details of the request and the delivery](110.png)

## Site Manager records an issue against a delivery

**Given **I am a site manager working at a site

**And **a materials request for a single item has multiple deliveries scheduled

**When **I log in

![I log in](111.png)

**And **I navigate to the site

![I navigate to the site](112.png)

**And **I navigate to the materials request page

![I navigate to the materials request page](113.png)

**And **I open the scheduled materials request

![I open the scheduled materials request](114.png)

**Then **I should see the details of the ordered item with its scheduled deliveries

![I should see the details of the ordered item with its scheduled deliveries](115.png)

**When **I select Record Delivery against the first scheduled delivery

![I select Record Delivery against the first scheduled delivery](116.png)

**And **I record that issues were found, with the actual quantity received, notes, photos and documents recorded

![I record that issues were found, with the actual quantity received, notes, photos and documents recorded](117.png)

**Then **the first delivery should be marked as delivered with issues

![the first delivery should be marked as delivered with issues](118.png)

**And **the materials request should remain as awaiting delivery

![the materials request should remain as awaiting delivery](119.png)

**And **the original requester and the company officers should receive a notification with the details of the request and the delivery

![the original requester and the company officers should receive a notification with the details of the request and the delivery](120.png)

## Site Manager rejects a delivery

**Given **I am a site manager working at a site

**And **a materials request for a single item has multiple deliveries scheduled

**When **I log in

![I log in](121.png)

**And **I navigate to the site

![I navigate to the site](122.png)

**And **I navigate to the materials request page

![I navigate to the materials request page](123.png)

**And **I open the scheduled materials request

![I open the scheduled materials request](124.png)

**Then **I should see the details of the ordered item with its scheduled deliveries

![I should see the details of the ordered item with its scheduled deliveries](125.png)

**When **I select Reject Delivery against the first scheduled delivery

![I select Reject Delivery against the first scheduled delivery](126.png)

**And **I record the reason that the delivery was rejected with notes, photos and documents recorded

![I record the reason that the delivery was rejected with notes, photos and documents recorded](127.png)

**Then **the first delivery should be marked as rejected

![the first delivery should be marked as rejected](128.png)

**And **the materials request should remain as awaiting delivery

![the materials request should remain as awaiting delivery](129.png)

**And **the original requester and the company officers should receive a notification with the details of the request and the delivery

![the original requester and the company officers should receive a notification with the details of the request and the delivery](130.png)

---

*Generated 2026-03-06 13:45*
