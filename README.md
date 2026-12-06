# Recruitment Tracker (Salesforce)

A learning project built while preparing for a Salesforce Developer role.

## Data model
- Candidate
- Position
- Application (master-detail to Position, lookup to Candidate)

## Progress
- [x] Week 1: data model, validation rules, Lightning app, sample data, reports, dashboards
- [x] Week 2: security model, roles, hierarchy, permissions
- [x] Week 3: Flows and migration from Workflow Rules / Process Builder
- [ ] Week 4: Flows and migration from Workflow Rules / Process Builder
- [ ] Week 6-7: Apex triggers and tests
- [ ] Week 8-9: Lightning Web Components and Aura

## Reports and dashboards (Week 1)
Built in the org and shown here as screenshots.

![Applications by Stage report](docs/screenshots/applications-by-stage-report.png)
![Recruitment overview dashboard](docs/screenshots/applications-dashboard.png)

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