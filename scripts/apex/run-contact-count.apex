// Quick test for ContactCountController
System.debug('=== Running ContactCountController Test ===');

// Test with null
Integer nullCount = ContactCountController.getContactCount(null);
System.debug('✓ Null test passed: ' + nullCount);

// Test with real Account
List<Account> accounts = [SELECT Id, Name FROM Account LIMIT 1];
if (!accounts.isEmpty()) {
    Integer count = ContactCountController.getContactCount(accounts[0].Id);
    System.debug('✓ Account "' + accounts[0].Name + '" has ' + count + ' contacts');
} else {
    System.debug('⚠ No accounts found in org');
}

System.debug('=== Test Complete ===');
