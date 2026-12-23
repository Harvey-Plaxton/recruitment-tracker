import { LightningElement, wire } from 'lwc';
import getCandidates from '@salesforce/apex/CandidateCollector.getCandidates';
import NAME_FIELD from '@salesforce/schema/Candidate__c.Name';
import EMAIL_FIELD from '@salesforce/schema/Candidate__c.email__c';
import COUNTRY_FIELD from '@salesforce/schema/Candidate__c.Country__c';

const COLUMNS = [
    { label: 'Name', fieldName: NAME_FIELD.fieldApiName, type: 'text' },
    { label: 'Email', fieldName: EMAIL_FIELD.fieldApiName, type: 'email' },
    { label: 'Country', fieldName: COUNTRY_FIELD.fieldApiName, type: 'text' }  
];

export default class CandidateList extends LightningElement {
    columns = COLUMNS;

    searchTerm = '';

    @wire(getCandidates)
    candidates;

    handleSearchChange(event) {
        this.searchTerm = event.target.value.trim().toLowerCase();
    }

    get filteredCandidates() {
        const rows = this.candidates?.data ?? [];
        if(!this.searchTerm) {
            return rows;
        }
        return rows.filter((row) =>
            (row.Name ?? '').toLowerCase().includes(this.searchTerm)
        );
    }

    get hasRows() {
        return this.filteredCandidates.length > 0;
    }
}