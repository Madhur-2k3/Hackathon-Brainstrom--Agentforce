// ============================================================
// STEP 2: Create Healthcare Facilities
// Object: HealthcareFacility
// Prereq: Step 1 (Hospital Accounts must exist)
// ============================================================

// Look up hospital accounts
Map<String, Id> hospitalMap = new Map<String, Id>();
for (Account a : [SELECT Id, Name FROM Account WHERE Name LIKE 'Onco Global%' AND Industry = 'Healthcare']) {
    hospitalMap.put(a.Name, a.Id);
}
System.debug('Found ' + hospitalMap.size() + ' hospital accounts');

List<HealthcareFacility> facilities = new List<HealthcareFacility>();

// --- Hyderabad Facilities ---
facilities.add(new HealthcareFacility(
    Name = 'Onco Global Banjara Hills Cancer Center',
    AccountId = hospitalMap.get('Onco Global Hyderabad')
));

facilities.add(new HealthcareFacility(
    Name = 'Onco Global Jubilee Hills Day Care Center',
    AccountId = hospitalMap.get('Onco Global Hyderabad')
));

facilities.add(new HealthcareFacility(
    Name = 'Onco Global HITEC City Diagnostics Hub',
    AccountId = hospitalMap.get('Onco Global Hyderabad')
));

// --- Bengaluru Facilities ---
facilities.add(new HealthcareFacility(
    Name = 'Onco Global Indiranagar Oncology Institute',
    AccountId = hospitalMap.get('Onco Global Bengaluru')
));

facilities.add(new HealthcareFacility(
    Name = 'Onco Global Whitefield Cancer Center',
    AccountId = hospitalMap.get('Onco Global Bengaluru')
));

// --- Chennai Facility ---
facilities.add(new HealthcareFacility(
    Name = 'Onco Global Nungambakkam Cancer Center',
    AccountId = hospitalMap.get('Onco Global Chennai')
));

// --- Mumbai Facility ---
facilities.add(new HealthcareFacility(
    Name = 'Onco Global Bandra Oncology Center',
    AccountId = hospitalMap.get('Onco Global Mumbai')
));

// --- Delhi Facility ---
facilities.add(new HealthcareFacility(
    Name = 'Onco Global Saket Cancer Hospital',
    AccountId = hospitalMap.get('Onco Global Delhi')
));

insert facilities;
System.debug('✅ Step 2 Complete: Inserted ' + facilities.size() + ' healthcare facilities');
for (HealthcareFacility f : facilities) {
    System.debug('   → ' + f.Name + ' (Id: ' + f.Id + ')');
}
