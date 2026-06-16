import { LightningElement, wire } from 'lwc';
import { NavigationMixin } from 'lightning/navigation';
import getTechnologyAccounts from '@salesforce/apex/AccountHelper.getTechnologyAccounts';

export default class TechnologyAccounts extends NavigationMixin(LightningElement) {
    accounts;
    error;
    isLoading = true;

    @wire(getTechnologyAccounts)
    wiredAccounts({ data, error }) {
        this.isLoading = false;
        if (data) {
            this.accounts = data.map(account => ({
                ...account,
                recordUrl: `/lightning/r/Account/${account.Id}/view`
            }));
            this.error = undefined;
        } else if (error) {
            this.error = error;
            this.accounts = undefined;
        }
    }

    get hasAccounts() {
        return Array.isArray(this.accounts) && this.accounts.length > 0;
    }

    get isEmpty() {
        return !this.isLoading && !this.error && (!this.accounts || this.accounts.length === 0);
    }

    get hasError() {
        return !!this.error;
    }

    get errorMessage() {
        if (!this.error) return '';
        return this.error.body ? this.error.body.message : this.error.message || 'An unexpected error occurred.';
    }
}
