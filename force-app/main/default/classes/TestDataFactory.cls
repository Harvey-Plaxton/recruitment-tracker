@IsTest
public with sharing class TestDataFactory {
    public static Position__c createPosition(String positionName){
        Position__c pos = new Position__c(Name = positionName, Stage__c = 'Vacant');
        insert as user pos;
        return pos;
    }
    public static Candidate__c createCandidate(String candidateName){
        Candidate__c can = new Candidate__c(Last_Name__c = candidateName);
        insert as user can;
        return can;
    }
    public static Application__c buildApplication(Id candidateId, Id positionId){
        Application__c ap = new Application__c(Candidate__c = candidateId, Position__c = positionId, Stage__c ='New');
        return ap;
    }
    public static List<Position__c> createPositions(Integer count){
        List<Position__c> positions = new List<Position__c>();
        for(Integer i=0;i<count;i++){
            Position__c pos = new Position__c(Name = 'Test ' + i, Stage__c = 'Vacant');
            positions.add(pos);
        }
        insert as user positions;
        return positions;
    }
    public static List<Application__c> buildApplications(Id candidateId, Id positionId, Integer count){
        List<Application__c> aps = new List<Application__c>();
        for(Integer i=0; i<count;i++){
            Application__c ap = buildApplication(candidateId, positionId);
            aps.add(ap);
        }
        return aps;
    }
    public static List<Position__c> createPositionswithApplications(Integer numPositions, Integer numAppsPerPos){
        //create the list of empty positions
        List<Position__c> positions = new List<Position__c>();
        for(Integer i=0;i<numPositions;i++){
            Position__c pos = new Position__c(Name = 'TestPosition' + i, Stage__c = 'Vacant');
            positions.add(pos);
        }
        //add them
        insert as user positions;
        //create the candidates
        List<Candidate__c> candidates = new List<Candidate__c>();
        for(Integer o=0; o<numAppsPerPos;o++){
            Candidate__c can = new Candidate__c(Last_Name__c = 'TestCandidate' + o);
            candidates.add(can);
        }
        insert as user candidates;
        //Create the applications
        List<Application__c> applications = new List<Application__c>();
        for(Integer j=0; j<numPositions;j++){
            Position__c pos = positions[j];
            //for each position, add the number of applications specified
            for(Integer k=0; k<numAppsPerPos; k++){
                applications.add(new Application__c(Name=pos.Name + 'Application ' + k,
                                                   Stage__c = 'New',
                                                   Position__c = pos.Id,
                                                   Candidate__c = candidates[k].Id));
            }
        }
        insert as user applications;
        return positions;
    }
}