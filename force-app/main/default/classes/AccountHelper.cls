/**
 * Utility class providing helper methods for Account record retrieval.
 */
public with sharing class AccountHelper {

    /**
     * Returns all Account records where the Industry field equals 'Technology'.
     *
     * @return List of Account records in the Technology industry
     * @example
     * List<Account> techAccounts = AccountHelper.getTechnologyAccounts();
     */
    @AuraEnabled(cacheable=true)
    public static List<Account> getTechnologyAccounts() {
        return [
            SELECT Id, Name, Industry, Phone, Website, BillingCity, BillingCountry
            FROM Account
            WHERE Industry = 'Technology'
            WITH USER_MODE
            ORDER BY Name
        ];
    }
}
