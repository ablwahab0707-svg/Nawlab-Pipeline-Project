/**
 * Test class for AccountHelper.
 */
@IsTest
private class AccountHelperTest {

    private static final String INDUSTRY_TECHNOLOGY = 'Technology';
    private static final String INDUSTRY_FINANCE    = 'Finance';
    private static final Integer TECH_RECORD_COUNT  = 251;
    private static final Integer OTHER_RECORD_COUNT = 10;

    @TestSetup
    static void setupTestData() {
        TestDataFactory.createAccountsByIndustry(TECH_RECORD_COUNT, INDUSTRY_TECHNOLOGY, true);
        TestDataFactory.createAccountsByIndustry(OTHER_RECORD_COUNT, INDUSTRY_FINANCE, true);
    }

    @IsTest
    static void shouldReturnTechnologyAccounts_WhenTechnologyAccountsExist() {
        // When
        Test.startTest();
        List<Account> result = AccountHelper.getTechnologyAccounts();
        Test.stopTest();

        // Then
        Assert.areEqual(
            TECH_RECORD_COUNT,
            result.size(),
            'Should return exactly ' + TECH_RECORD_COUNT + ' Technology accounts'
        );
    }

    @IsTest
    static void shouldReturnOnlyTechnologyIndustry_WhenMixedIndustriesExist() {
        // When
        Test.startTest();
        List<Account> result = AccountHelper.getTechnologyAccounts();
        Test.stopTest();

        // Then
        for (Account acct : result) {
            Assert.areEqual(
                INDUSTRY_TECHNOLOGY,
                acct.Industry,
                'Every returned account must have Industry = Technology'
            );
        }
    }

    @IsTest
    static void shouldReturnEmptyList_WhenNoTechnologyAccountsExist() {
        // Given — delete all Technology accounts so none remain
        List<Account> techAccounts = [SELECT Id FROM Account WHERE Industry = :INDUSTRY_TECHNOLOGY];
        delete techAccounts;

        // When
        Test.startTest();
        List<Account> result = AccountHelper.getTechnologyAccounts();
        Test.stopTest();

        // Then
        Assert.areEqual(0, result.size(), 'Should return an empty list when no Technology accounts exist');
    }

    @IsTest
    static void shouldReturnAccountsOrderedByName_WhenTechnologyAccountsExist() {
        // When
        Test.startTest();
        List<Account> result = AccountHelper.getTechnologyAccounts();
        Test.stopTest();

        // Then
        for (Integer i = 1; i < result.size(); i++) {
            Assert.isTrue(
                result[i - 1].Name <= result[i].Name,
                'Accounts should be ordered by Name ascending'
            );
        }
    }
}
