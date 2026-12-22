trigger blockDeletedPositions on Position__c (before delete) {
    List<String> stages = new List<String>{'New', 'Considering', 'Interview'};
    for (Position__c pos: [SELECT Id FROM Position__c
                                WHERE Id IN
                                (SELECT Position__c FROM Application__c WHERE Stage__c IN :stages)
                                AND
                                Id IN :Trigger.old
                            ]){
                                Trigger.oldMap.get(pos.Id).addError(
                                    'Cannot delete position with open applications.'
                                );
                            } 
}