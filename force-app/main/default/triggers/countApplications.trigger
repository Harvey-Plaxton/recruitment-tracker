trigger countApplications on Application__c (after insert, after update) {
    Set<Id> positionIds = new Set<Id>();
    for (Application__c app : Trigger.new){
        positionIds.add(app.Position__c);
    }
    //We now have a list of position Ids from the triggering applications
    //Now get the positions from the IDs

    List<Position__c> matchingPositions = [SELECT Id, Applications_Apex_Test__c,(SELECT Id FROM Applications__r)
                                            FROM
                                            Position__c
                                            WHERE Id IN :positionIds ];

    for (Position__c pos : matchingPositions){
        pos.Applications_Apex_Test__c = pos.Applications__r.size();
    }

    update matchingPositions;

}