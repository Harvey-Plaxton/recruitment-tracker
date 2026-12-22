public with sharing class CloseOldPositions implements Database.Batchable<sObject>, Database.Stateful{
	public Integer recordsProcessed = 0;
    public Database.QueryLocator start(Database.BatchableContext bc){
        return Database.getQueryLocator(
        	'SELECT ID, Stage__c FROM Position__c WHERE Stage__c = \'Vacant\' AND CreatedDate < LAST_N_DAYS:90', AccessLevel.USER_MODE);
    }
    public void execute(Database.BatchableContext bc, List<Position__c> scope){
        for (Position__c position: scope){
            position.Stage__c = 'Expired';
			recordsProcessed +=1;            
        }
        update as user scope;
    }
    public void finish(Database.BatchableContext bc) {
        System.debug(recordsProcessed + ' records processed.');
        AsyncApexJob job = [SELECT Id, Status, NumberofErrors, JobItemsProcessed, TotalJobItems FROM AsyncApexJob WHERE Id = :bc.getJobId() WITH USER_MODE];
        System.debug('CloseOldPositions finished. Status: ' + job.Status
        	+ ', batches processed: ' + job.JobItemsProcessed + '/' + job.TotalJobItems
       	 	+ ', errors: ' + job.NumberOfErrors
        	+ ', positions expired: ' + recordsProcessed);
    }
}