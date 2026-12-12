List<Candidate__c> canList = new List<Candidate__c>{
    new Candidate__c(Name = 'John', Last_Name__c = 'Doe', Country__c = 'US'),
    new Candidate__c(Name = 'Jane', Last_Name__c = 'Smith', Country__c = 'CA'),
    new Candidate__c(Name = 'Michael', Last_Name__c = 'Johnson', Country__c = 'GB'),
    new Candidate__c(Name = 'Emily', Last_Name__c = 'Davis', Country__c = 'AU'),
    new Candidate__c(Name = 'David', Last_Name__c = 'Wilson', Country__c = 'NZ')
};
insert as User canList;

