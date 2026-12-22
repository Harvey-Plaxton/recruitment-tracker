@IsTest
private with sharing class TestblockDeletedPositions {
    @IsTest static void TestDeletePositionwithOneApplication(){
        List<Position__c> positions = TestDataFactory.createPositionswithApplications(1,1);
        Test.startTest();
        	Database.DeleteResult result = Database.delete(positions[0], false, AccessLevel.USER_MODE);
        Test.stopTest();
        Assert.isFalse(result.isSuccess());
        Assert.isTrue(result.getErrors().size()>0);
        Assert.areEqual('Cannot delete position with open applications.',result.getErrors()[0].getMessage());
    }
    @IsTest static void TestDeleteMultiplePositionsWithMultipleApplications(){
        List<Position__c> positions = TestDataFactory.createPositionswithApplications(200,2);
        Test.startTest();
        	List<Database.DeleteResult> results = Database.delete(positions, false, AccessLevel.USER_MODE);
        Test.stopTest();
        for(Database.DeleteResult dr : results){
            Assert.isFalse(dr.isSuccess());
        	Assert.isTrue(dr.getErrors().size()>0);
        	Assert.areEqual('Cannot delete position with open applications.',dr.getErrors()[0].getMessage());
        }
    }
    @IsTest static void TestallowPositionswithNoApplications(){
        List<Position__c> positions = TestDataFactory.createPositionswithApplications(200,0);
        Test.startTest();
        	List<Database.DeleteResult> results = Database.delete(positions, false, AccessLevel.USER_MODE);
        Test.stopTest();
        for(Database.DeleteResult dr : results){
            Assert.isTrue(dr.isSuccess());
        }
    }
}