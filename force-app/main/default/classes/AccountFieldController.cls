public with sharing class AccountFieldController {
    public class FieldValue {
        @AuraEnabled public String apiName;
        @AuraEnabled public String label;
        @AuraEnabled public String value;

        public FieldValue(String apiName, String label, String value) {
            this.apiName = apiName;
            this.label = label;
            this.value = value;
        }
    }

    @AuraEnabled(cacheable=true)
    public static List<FieldValue> getAccountFields(Id accountId) {
        if (accountId == null) {
            throw new AuraHandledException('Account Id is required.');
        }

        Map<String, Schema.SObjectField> fieldMap = Account.SObjectType.getDescribe().fields.getMap();
        List<String> queryableFields = new List<String>();

        for (String fieldName : fieldMap.keySet()) {
            Schema.DescribeFieldResult fieldDescribe = fieldMap.get(fieldName).getDescribe();
            if (fieldDescribe.isQueryable() && fieldDescribe.isAccessible()) {
                queryableFields.add(fieldName);
            }
        }

        queryableFields.sort();
        if (queryableFields.isEmpty()) {
            return new List<FieldValue>();
        }

        String soql = 'SELECT ' + String.join(queryableFields, ',') + ' FROM Account WHERE Id = :accountId';
        Account acct = Database.query(soql);

        List<FieldValue> values = new List<FieldValue>();
        for (String fieldName : queryableFields) {
            Schema.DescribeFieldResult fieldDescribe = fieldMap.get(fieldName).getDescribe();
            Object rawValue = acct.get(fieldName);
            String textValue = rawValue == null ? '' : String.valueOf(rawValue);
            values.add(new FieldValue(fieldName, fieldDescribe.getLabel(), textValue));
        }

        return values;
    }
}
