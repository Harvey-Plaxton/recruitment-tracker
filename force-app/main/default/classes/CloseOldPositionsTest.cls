@IsTest
private with sharing class CloseOldPositionsTest {
    @TestSetup static void setup(){
        List<Position__c> positions = new List<Position__c>();
        //insert 10 positions that are created over 90 days ago and are vacant
        for (Integer i=0; i<10; i++){
            positions.add(
            	new Position__c(
                	Name = 'TestPosition ' + i,
                	Stage__C = 'Vacant'));
        }
        insert as user positions;
        For(Position__c pos : positions){
            Test.setCreatedDate(pos.Id, Datetime.now().addDays(-100));
        }
        // insert a control where the position isnt old enough to expire
        insert new Position__c(Name = 'Recent Vacant', Stage__c = 'Vacant');
        // insert a control where the position stage isnt vacant
        insert new Position__c(Name = 'Not vacant', Stage__c = 'Filled');
    }
    @IsTest static void test(){
        Test.startTest();
        CloseOldPositions cop = new CloseOldPositions();
        Id batchId = Database.executeBatch(cop);
        Test.stopTest();
        Assert.AreEqual(10,[SELECT COUNT() FROM Position__c WHERE Stage__c = 'Expired' WITH USER_MODE]);
        Assert.areEqual(1,  [SELECT COUNT() FROM Position__c WHERE Name = 'Recent Vacant' AND Stage__c = 'Vacant']);
        Assert.areEqual(1,  [SELECT COUNT() FROM Position__c WHERE Name = 'Not Vacant' AND Stage__c = 'Filled']);
    }
}