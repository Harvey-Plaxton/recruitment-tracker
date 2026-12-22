@IsTest
private with sharing class TestpreventDuplicateApplications {
    @IsTest static void TestTwoApplications() {
		//create test data
		Candidate__c candidate = TestDataFactory.createCandidate('Bulk Candidate');
        Position__c position = TestDataFactory.createPosition('Bulk Position');
        //insert the first application to duplicate check the tests
        Application__c app = new Application__c(Candidate__c = candidate.Id, Position__c = position.Id);
        insert as user app;
        //Create test applications
        List<Application__c> applications = TestDataFactory.buildApplications(candidate.Id, position.Id, 200);
        //Begin test
        Test.startTest();
        	List<Database.SaveResult> results = Database.insert(applications, false);
        Test.stopTest();
        //Verify that for each record the insert was stopped by preventDuplicateApplications
        for(Database.SaveResult dr : results){
            Assert.isFalse(dr.isSuccess());
            Assert.isTrue(dr.getErrors().size()>0);
            Assert.areEqual('Cannot add duplicate applications.', dr.getErrors()[0].getMessage());
        }
    }
    @IsTest static void TestnonDuplicateApplication(){
        //create test data
		Candidate__c candidate = TestDataFactory.createCandidate('Bulk Candidate');
        Position__c position1 = TestDataFactory.createPosition('Bulk Position1');
        Position__c position2 = TestDataFactory.createPosition('Bulk Position2');
        //create an application for both positions
        Application__c app1 = new Application__c(Candidate__c = candidate.Id, Position__c = position1.Id);
        Application__c app2 = new Application__c(Candidate__c = candidate.Id, Position__c = position2.Id);
        //Insert the first application
        insert as user app1;
        //Test inserting the second
        Test.startTest();
        	Database.SaveResult result = Database.insert(app2, false);
        Test.stopTest();
        Assert.isTrue(result.isSuccess());
        
    }
}