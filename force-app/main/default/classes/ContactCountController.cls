/**
 * AuraEnabled controller that returns the count of Contact records
 * related to a specified Account.
 */
public with sharing class ContactCountController {

    /**
     * Returns the number of Contacts associated with the given Account.
     *
     * @param accountId The Id of the Account whose Contacts will be counted
     * @return Integer count of related Contact records; 0 if accountId is null
     * @throws AuraHandledException when a SOQL exception occurs
     * @example
     * Integer count = ContactCountController.getContactCount(accountId);
     */
    @AuraEnabled(cacheable=true)
    public static Integer getContactCount(Id accountId) {
        if (accountId == null) {
            return 0;
        }
        try {
            return [
                SELECT COUNT()
                FROM Contact
                WHERE AccountId = :accountId
                WITH USER_MODE
            ];
        } catch (Exception e) {
            throw new AuraHandledException(e.getMessage());
        }
    }
}
