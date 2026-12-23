# Recruitment Tracker (Salesforce)

A learning project built while preparing for a Salesforce Developer role.

## Data model
- Candidate
- Position
- Application (master-detail to Position, lookup to Candidate)

## Progress
- [x] Week 1: data model, validation rules, Lightning app, sample data, reports, dashboards
- [x] Week 2: security model, roles, hierarchy, permissions
- [x] Week 3: Flow builder
- [x] Week 4: Flows and migration from Workflow Rules / Process Builder
- [x] Week 5: Apex classes, VS Code integration, DML, Javascript Test Page
- [x] Week 6-7: Apex triggers and tests
- [x] Week 8: Lightning Web Components and Aura
- [ ] Week 9: Lightning Web Components and Aura II


## Reports and dashboards (Week 1)
Built in the org and shown here as screenshots.

![Applications by Stage report](docs/screenshots/applications-by-stage-report.png)
![Recruitment overview dashboard](docs/screenshots/applications-dashboard.png)

## Validation Rules (Week 1)
Created 4 validation rules: Salary Expectation cannot be negative, Stage cannot be "Offer" if Interview Date is empty, applicant's country and position country must match to allow application creation, Expected Salary cannot be outside 15% of salary range of the chosen position.

## Security model (Week 2)
- Org-wide default for Positions: Private
- Roles: Recruiter Manager (above) and Recruiter
- Permission set: Salary Viewer (field access to Salary Expectation)
- Test users (not stored in repo): one manager and one recruiter, checked with Login As

![Role hierarchy](docs/screenshots/role-hierarchy.png)

## Flows (Week 3)
| Flow | Type | What it does |
|---|---|---|
| Set Stage on New Applications | Record-triggered (before save) | Sets Stage to "New" on new Applications |
| Mark Position Filled | Record-triggered (after save) | Updates the Position to "Filled" when an Application is Accepted |
| Create Candidate and Application | Screen | Guided form to create a Candidate and Application together |
| Post unfilled or expired positions | Schedule-triggered | Chatter posts no positions that are expired or soon to expire |

 Flows include fault paths to handle errors.

![Set new applicaiton stage](docs/screenshots/flow-set-position-stage.png)
![Mark positions as filled](docs/screenshots/flow-mark-position-filled.png)
![create new applications and candidates](docs/screenshots/flow-new-candidate-screen.png)
![Post expired or soon to expire positions](docs/screenshots/flow-unfilled-positions.png)

## System settings changed (Week 3)
- Allowed admins to run flows as another user (Setup > Process Automation Settings)

## Migration into flows (Week 4)

Created Alert User on Applicaiton update Workflow rule. Used example email template for testing only.

Used Migrate to flow to migrate the workflow rule into Flows and verified functionality.

Created Process Notify candidate owner of acceptance to post message to the owner of the relevant candidate record when their application is accepted.

Migrated process to flow. Built new variables to fulfill post to chatter requirements that differ from processes. Verified flow functionality.

## Javascript Practice (Week 5)
Built a test shopping page in javascript in playcode.io. Page included button toggle for empty input bar. A clear list option. A search filter. And individual item deletion.
![Page1](docs/screenshots/shopping-page-1.png) ![Page2](docs/screenshots/shopping-page-2.png)

Built a javascript async function with try catch block to collect candidate data from fetch API. 
![FetchCandidates](docs/screenshots/get-candidates.png)

## Apex Classes and Scripts (Week 5)
Built Apex class CandidateService with static method to return a list of candidates with more than or equal to 2 applications.

This brought up a complication with the country matching validation rule created in week 1. The validation rule checked if the candidate's country (from global country picklist), matched the position's country (from address country). However the address country used 2 letter ISO format, whereas hte global picklist used country names. This prevented me from creating test applications. To fix this, I created an apex script that reconstructed the custom values of the global country picklist, setting the labels to the country names, and the API values to the 2 letter ISO format. However, this enocuntered another error as duplicate labels were encountered even after the prior picklist was set to inactive. A further fix was applied to the label part of the apex script, setting the label to have an "_" underscore at the end. A clarity choice to test functionality that could be otherwise set to a blank " " space otherwise. In future, I could create a new global country picklist, or have selected the same picklist at the creation of the Position Object.

After that fix, I tested the CandidateService Class method getCandidates in teh testCandidateService apex script, retrieving the sample candidate I had created.

![retrieveCandidates](docs/screenshots/candidate-test-output.png)

Finally I created an apex method using DML in InsertNewCandidates to insert a list of 5 candidates in one statement.

![insertCandidates](docs/screenshots/new-candidates.png)

## Apex Triggers (Week 6)

Created Apex Trigger preventDuplicateApplications that triggers before insert on Applications. The trigger is constructed with appropriate bulkification. The trigger checks if the list of created applications has an already existing application with the same candidate and position. If it does, it triggers an error. If not, the application is added to the list of applications that the trigger checks against.

Created test Apex Trigger countApplications that triggers after insert or update on Applications. The trigger retrives the positions related to the triggering applications, then retrieved all applications relating to the modified positions. Then updates the position field Applications_Apex_Test__c to a count of the number of applications related to it. The trigger is bulkified by updating the positions in one DML call, as well as only updating the positions that could have been changed by new applications.

Created Apex Trigger blockDeletedPositions that triggers before delete on Positions. The trigger blocks positions from being deleted if it has a related application in the 'New', 'Considering', or 'Interviewing' stage within a bulkified SOQL For-loop.

## Apex Testing (Week 7)
Created TestDataFactory with test methods to insert new Candidate, Position, as well as insert a list of positions given integer parameter of positions to create. Also includes methods to return (not insert) a single application or a list of applications for given position and candidate ID parameters.

Used the TestDataFactory methods in TestpreventDuplicateApplications, which tests the preventDuplicateApplications week 6 class in the bulk negative and the positive case, achieving 100% coverage.

Added new method to the TestDataFactory that takes a number of positions and number of applications per position as parameters, then inserts the given selection into the database as a test. The method is careful to not use duplicate candidate+position when inserting the given number of applications for a single position.

Used the new Factory method to test bulk positive and bulk negative for the week 6 blockDeletedPositions trigger. Achieved 100% coverage.

## Batch Apex (Week 7)
Created batch apex class CloseOldPositions which closes positions that were created over 90 days ago that are still vacant. It sets the position stage to Expired. 

Created test class that inserts 10 positions that are vacant and over 90 days old, plus two control records (not vacant, and not old enough). Achieved 100% coverage on the CloseOldPositions class.

## API Callout (Week 7)
Authorised a free public API endpoint for test data. https://randomuser.me

Created apex class Candidate Callout with two methods. One method to make a GET callout to the API, taking an integer count as a parameter, which returns the GET response containing a collection of users with details. The number of users returned is equal to the integer parameter specified. A second method generateCandidates() strips the response data for key details to create a new candidate for each user in the response. Added a limit in the method that allows only a maximum of 500 candidates to be generated so as to not exceed Org limits. Mainly the size limit on callouts.

Tested the Candidate callout by creating a static resource of 2 users in a response, then created a mock test class to achieve 100% coverage on the class.

## Lightning Web Components (Week 8)
Created new Apex Class CandidateCollector that returns all candidates. Class called using wire decorator in LWC candidateList that displays the collected candidate records in a lightning table. Then, created lightning app page Candidate Constructor which displays the LWC. 

Modified the candidateList LWC to include a search by name search bar that is case insensitive, and uses conditional directives.

Modified the LWC xml code further to allow the LWC to appear on the Position__c record page.

![candidateLWC](docs/screenshots/candidate-lwc.png)