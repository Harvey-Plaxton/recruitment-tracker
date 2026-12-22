@IsTest
private class CandidateCalloutTest {
    
    @IsTest
    static void testGenerateCandidatesSuccess() {
        StaticResourceCalloutMock mock = new StaticResourceCalloutMock();
        mock.setStaticResource('GetUserResource');
        mock.setStatusCode(200);
        mock.setHeader('Content-Type', 'application/json;charset=UTF-8');
        Test.setMock(HttpCalloutMock.class, mock);

        Test.startTest();
        List<Candidate__c> created = CandidateCallout.generateCandidates(2);
        Test.stopTest();

        Assert.areEqual(2, created.size(), 'Should create 2 candidates from the mock JSON.');
        
        List<Candidate__c> queried = [
            SELECT Name, Last_Name__c, Phone__c, email__c, Country__c 
            FROM Candidate__c 
            ORDER BY Name ASC
        ];
        Assert.areEqual(2, queried.size(), '2 candidates should be inserted into the database.');
        Assert.areEqual('brooke', queried[0].Name, 'First name should be parsed from email.');
        Assert.areEqual('morris', queried[0].Last_Name__c, 'Last name should be parsed from email.');
        Assert.areEqual('NZ', queried[0].Country__c, 'Country should match the 2-letter ISO code.');
    }

    @IsTest
    static void testGenerateCandidatesLimitExceeded() {
        Boolean exceptionThrown = false;
        
        Test.startTest();
        try {
            CandidateCallout.generateCandidates(501);
        } catch (IllegalArgumentException e) {
            exceptionThrown = true;
        }
        Test.stopTest();

        Assert.isTrue(exceptionThrown, 'Should throw IllegalArgumentException when count exceeds max limit.');
    }

    @IsTest
    static void testGenerateCandidatesHttpError() {
        StaticResourceCalloutMock mock = new StaticResourceCalloutMock();
        mock.setStaticResource('GetUserResource');
        mock.setStatusCode(500);
        Test.setMock(HttpCalloutMock.class, mock);

        Test.startTest();
        List<Candidate__c> created = CandidateCallout.generateCandidates(2);
        Test.stopTest();

        Assert.isTrue(created.isEmpty(), 'Should return an empty list when API returns status 500.');
    }
}