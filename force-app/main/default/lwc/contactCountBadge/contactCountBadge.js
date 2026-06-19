import { LightningElement, api, wire } from 'lwc';
import getContactCount from '@salesforce/apex/ContactCountController.getContactCount';

export default class ContactCountBadge extends LightningElement {
    @api recordId;

    count;
    error;
    isLoading = true;

    @wire(getContactCount, { accountId: '$recordId' })
    wiredCount({ data, error }) {
        this.isLoading = false;
        if (data !== undefined) {
            this.count = data;
            this.error = undefined;
        } else if (error) {
            this.error = error;
            this.count = undefined;
        }
    }

    get hasError() {
        return !!this.error;
    }

    get errorMessage() {
        if (!this.error) return '';
        return this.error.body ? this.error.body.message : this.error.message || 'An unexpected error occurred.';
    }

    get badgeClass() {
        return this.count > 5
            ? 'badge badge_green'
            : 'badge badge_yellow';
    }
}
