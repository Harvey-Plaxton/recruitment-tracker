trigger preventDuplicateApplications on Application__c (before insert) {
    //Check if Application has a matching candidate and application

    //Make a set of teh incoming candidates and positions they are applying for, using sets to remove duplicates
    Set<Id> candidateIds = new Set<Id>();
    Set<Id> positionIds = new Set<Id>();

    // Now populate the sets with the Ids from the attempted applications:
    for (Application__c app:Trigger.new) {
        candidateIds.add(app.Candidate__c);
        positionIds.add(app.Position__c);
    }

    // Now create a list of all the currently existing pairs of candidate and position on
    // the system that have both that candidate and position from the triggering list
    Set<String> existingPairs = new Set<String>();
    for (Application__c exists : [SELECT Candidate__c, Position__c
                                    FROM Application__c
                                    WHERE
                                    Candidate__c IN :candidateIds
                                    AND
                                    Position__c IN :positionIds]) {
        existingPairs.add(exists.Candidate__c + '-' + exists.Position__c);
                                    }
    //Now we have a Set of every Candidate+Position combination on the system from the applications provided
    //All we do now is block the duplicates
    for (Application__c app: Trigger.new) {
        String key = app.Candidate__c + '-' + app.Position__c;
        if (existingPairs.contains(key)) {
            app.addError('Cannot add duplicate applications.');
        } else {
            existingPairs.add(key);
        }
    }
}