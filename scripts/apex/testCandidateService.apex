List<AggregateResult> Result = CandidateService.getCandidates();
for (AggregateResult ar : Result) {
    System.debug('Candidate Id: ' + ar.get('Candidate__c') + ', Candidate Name: ' + ar.get('candidateName') + ', Total Applications: ' + ar.get('totalAPPS'));
}
