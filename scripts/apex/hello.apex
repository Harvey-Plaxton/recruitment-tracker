// Use .apex files to store anonymous Apex.
// You can execute anonymous Apex in VS Code by selecting the
//     apex text and running the command:
//     SFDX: Execute Anonymous Apex with Currently Selected Text
// You can also execute the entire file by running the command:
//     SFDX: Execute Anonymous Apex with Editor Contents

List<Schema.PicklistEntry> entries = Position__c.Location__CountryCode__s.getDescribe().getPicklistValues();
String chunk = '';
Integer part = 1;

for (Integer i = 0; i < entries.size(); i++) {
    Schema.PicklistEntry e = entries[i];
    chunk += '<customValue><fullName>' + e.getValue() + '</fullName><default>false</default><label>' + e.getLabel().escapeXml() + '_</label></customValue>';

    if (Math.mod(i + 1, 70) == 0 || i == entries.size() - 1) {
        System.debug('PART_' + part + '_START ' + chunk);
        chunk = '';
        part++;
    }
}

System.debug('CANDIDATE: ' + [SELECT Id, Name, Country__c FROM Candidate__c LIMIT 20]);
System.debug('POSITION: ' + [SELECT Id, Name, Location__CountryCode__s FROM Position__c LIMIT 20]);
