// ============================================================
// STEP 11: Create Service Territories (one per facility)
// Object: ServiceTerritory
// Prereq: Step 10 (OperatingHours)
// ============================================================

// Look up operating hours
Map<String, Id> ohMap = new Map<String, Id>();
for (OperatingHours oh : [SELECT Id, Name FROM OperatingHours WHERE Name LIKE '%Facility Hours%']) {
    ohMap.put(oh.Name, oh.Id);
}

List<ServiceTerritory> territories = new List<ServiceTerritory>();

territories.add(new ServiceTerritory(
    Name = 'ST_Banjara_Hills',
    OperatingHoursId = ohMap.get('Banjara Hills Facility Hours'),
    IsActive = true,
    Street = 'Plot No. 8-2-120, Road No. 12, Banjara Hills',
    City = 'Hyderabad',
    State = 'Telangana',
    PostalCode = '500034',
    Country = 'India',
    Description = 'Scheduling territory for Onco Global Banjara Hills Cancer Center'
));

territories.add(new ServiceTerritory(
    Name = 'ST_Jubilee_Hills',
    OperatingHoursId = ohMap.get('Jubilee Hills Facility Hours'),
    IsActive = true,
    Street = 'Plot No. 36, Jubilee Hills',
    City = 'Hyderabad',
    State = 'Telangana',
    PostalCode = '500033',
    Country = 'India',
    Description = 'Scheduling territory for Onco Global Jubilee Hills Day Care Center'
));

territories.add(new ServiceTerritory(
    Name = 'ST_HITEC_City',
    OperatingHoursId = ohMap.get('HITEC City Facility Hours'),
    IsActive = true,
    Street = 'Cyber Towers, HITEC City',
    City = 'Hyderabad',
    State = 'Telangana',
    PostalCode = '500081',
    Country = 'India',
    Description = 'Scheduling territory for Onco Global HITEC City Diagnostics Hub'
));

territories.add(new ServiceTerritory(
    Name = 'ST_Indiranagar',
    OperatingHoursId = ohMap.get('Indiranagar Facility Hours'),
    IsActive = true,
    Street = '100 Feet Road, Indiranagar',
    City = 'Bengaluru',
    State = 'Karnataka',
    PostalCode = '560038',
    Country = 'India',
    Description = 'Scheduling territory for Onco Global Indiranagar Oncology Institute'
));

territories.add(new ServiceTerritory(
    Name = 'ST_Whitefield',
    OperatingHoursId = ohMap.get('Whitefield Facility Hours'),
    IsActive = true,
    Street = 'ITPL Main Road, Whitefield',
    City = 'Bengaluru',
    State = 'Karnataka',
    PostalCode = '560066',
    Country = 'India',
    Description = 'Scheduling territory for Onco Global Whitefield Cancer Center'
));

territories.add(new ServiceTerritory(
    Name = 'ST_Nungambakkam',
    OperatingHoursId = ohMap.get('Nungambakkam Facility Hours'),
    IsActive = true,
    Street = 'Anna Salai, Nungambakkam',
    City = 'Chennai',
    State = 'Tamil Nadu',
    PostalCode = '600034',
    Country = 'India',
    Description = 'Scheduling territory for Onco Global Nungambakkam Cancer Center'
));

territories.add(new ServiceTerritory(
    Name = 'ST_Bandra',
    OperatingHoursId = ohMap.get('Bandra Facility Hours'),
    IsActive = true,
    Street = 'Linking Road, Bandra West',
    City = 'Mumbai',
    State = 'Maharashtra',
    PostalCode = '400050',
    Country = 'India',
    Description = 'Scheduling territory for Onco Global Bandra Oncology Center'
));

territories.add(new ServiceTerritory(
    Name = 'ST_Saket',
    OperatingHoursId = ohMap.get('Saket Facility Hours'),
    IsActive = true,
    Street = 'Saket District Centre, Press Enclave Marg',
    City = 'New Delhi',
    State = 'Delhi',
    PostalCode = '110017',
    Country = 'India',
    Description = 'Scheduling territory for Onco Global Saket Cancer Hospital'
));

insert territories;
System.debug('✅ Step 11 Complete: Inserted ' + territories.size() + ' service territories');
for (ServiceTerritory st : territories) {
    System.debug('   → ' + st.Name + ' (Id: ' + st.Id + ')');
}
