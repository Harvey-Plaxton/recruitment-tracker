public with sharing class CandidateService {
    public static List<AggregateResult> getCandidates() {
        return [SELECT Candidate__c, Candidate__r.Name candidateName, COUNT(Id) totalAPPS FROM Application__c WHERE Candidate__c != null GROUP BY Candidate__c,
        Candidate__r.Name HAVING COUNT(Id) >= 2];
    }
}