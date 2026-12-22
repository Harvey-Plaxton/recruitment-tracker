public class CandidateCallout {
    private static final Integer MAX_CANDIDATES = 500;
    
    public static HttpResponse makeGetCallout(Integer count){
        Http http = new Http();
		HttpRequest request = new HttpRequest();
		request.setEndpoint('https://randomuser.me/api/?results=' + count);
		request.setMethod('GET');
		HttpResponse response = http.send(request);
        return response;
    }
    
    public static List<Candidate__c> generateCandidates(Integer count){
        
         if (count == null || count < 1 || count > MAX_CANDIDATES) {
            throw new IllegalArgumentException(
                'Count must be between 1 and ' + MAX_CANDIDATES + '.'
            );
        }
        
        
        HttpResponse response = makeGetCallout(count);
        List<Candidate__c> candidates = new List<Candidate__c>();
        
        if(response.getStatusCode() == 200){
        
            Map<String, Object> results = (Map<String, Object>) JSON.deserializeUntyped(response.getBody());
            List<Object> users = (List<Object>) results.get('results');
            
            for (Object u : users){
                Map<String, Object> user = (Map<String, Object>) u;
                String email = (String) user.get('email');
                String firstName = email.substringBefore('.');
                String lastName = email.substringBetween('.','@');
                String country = (String) user.get('nat');
                String phone = (String) user.get('phone');
                Candidate__c candidate = new Candidate__c(
                    Name = firstName,
                    Last_Name__c = lastName,
                    Phone__c = phone,
                    email__c = email,
                    Country__c = country);
                candidates.add(candidate);
                }
            if(candidates.size()>0){
                insert as user candidates;
            }
        	}
        return candidates;
    }
}