/**
 * Centralised factory for creating test SObject records.
 * All methods insert records by default; pass false to skip DML.
 */
@IsTest
public class TestDataFactory {

    /**
     * Creates Account records with a specified Industry value.
     *
     * @param count      Number of records to create
     * @param industry   Value to set for the Industry field
     * @param doInsert   Whether to insert records into the database
     * @return List of Account records
     */
    public static List<Account> createAccountsByIndustry(Integer count, String industry, Boolean doInsert) {
        List<Account> accounts = new List<Account>();
        for (Integer i = 0; i < count; i++) {
            accounts.add(new Account(
                Name = industry + ' Account ' + i,
                Industry = industry
            ));
        }
        if (doInsert) {
            insert accounts;
        }
        return accounts;
    }
}
