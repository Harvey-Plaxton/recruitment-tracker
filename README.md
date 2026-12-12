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
- [ ] Week 6-7: Apex triggers and tests
- [ ] Week 8-9: Lightning Web Components and Aura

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