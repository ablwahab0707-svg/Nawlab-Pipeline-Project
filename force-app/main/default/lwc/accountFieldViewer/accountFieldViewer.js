import { LightningElement, api, wire, track } from 'lwc';
import getAccountFields from '@salesforce/apex/AccountFieldController.getAccountFields';

export default class AccountFieldViewer extends LightningElement {
    @api recordId;
    @track fields;
    @track error;
    @track isLoading = true;

    @wire(getAccountFields, { accountId: '$recordId' })
    wiredFields({ error, data }) {
        this.isLoading = false;
        if (data) {
            this.fields = data;
            this.error = undefined;
        } else if (error) {
            this.error = error;
            this.fields = undefined;
        }
    }

    get hasFields() {
        return Array.isArray(this.fields) && this.fields.length > 0;
    }

    get errorMessage() {
        if (!this.error) return '';
        return this.error.body ? this.error.body.message : this.error.message;
    }
}
