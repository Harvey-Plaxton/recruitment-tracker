public with sharing class CandidateCollector {
    @AuraEnabled(cacheable=true)
    public static List<Candidate__c> getCandidates() {
        return [
            SELECT Id, Name, email__c, Country__c
            FROM Candidate__c
            WITH USER_MODE
            ORDER BY CreatedDate DESC
        ];
    }
}