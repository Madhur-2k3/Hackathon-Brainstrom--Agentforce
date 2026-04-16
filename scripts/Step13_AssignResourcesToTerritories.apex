// ============================================================
// STEP 13: Assign Doctor Resources to Facility Territories
// Object: ServiceTerritoryMember
// Prereq: Steps 11, 12
// ============================================================

// Look up service resources
Map<String, Id> srMap = new Map<String, Id>();
for (ServiceResource sr : [SELECT Id, Name FROM ServiceResource WHERE IsActive = true AND Name LIKE 'SR_%']) {
    srMap.put(sr.Name, sr.Id);
}

// Look up service territories
Map<String, Id> stMap = new Map<String, Id>();
for (ServiceTerritory st : [SELECT Id, Name FROM ServiceTerritory WHERE IsActive = true AND Name LIKE 'ST_%']) {
    stMap.put(st.Name, st.Id);
}

// Look up doctor operating hours
Map<String, Id> ohMap = new Map<String, Id>();
for (OperatingHours oh : [SELECT Id, Name FROM OperatingHours WHERE Name LIKE 'Dr.%']) {
    ohMap.put(oh.Name, oh.Id);
}

System.debug('Resources: ' + srMap.size() + ' | Territories: ' + stMap.size() + ' | OH: ' + ohMap.size());

List<ServiceTerritoryMember> members = new List<ServiceTerritoryMember>();

// Start date for all assignments
Date startDate = Date.today();

// --- Hyderabad: Banjara Hills ---
members.add(new ServiceTerritoryMember(
    ServiceResourceId = srMap.get('SR_Ananya_Rao'),
    ServiceTerritoryId = stMap.get('ST_Banjara_Hills'),
    TerritoryType = 'P',  // Primary
    EffectiveStartDate = startDate,
    OperatingHoursId = ohMap.get('Dr. Ananya Rao Clinic Hours')
));

members.add(new ServiceTerritoryMember(
    ServiceResourceId = srMap.get('SR_Vivek_Menon'),
    ServiceTerritoryId = stMap.get('ST_Banjara_Hills'),
    TerritoryType = 'P',
    EffectiveStartDate = startDate,
    OperatingHoursId = ohMap.get('Dr. Vivek Menon Clinic Hours')
));

members.add(new ServiceTerritoryMember(
    ServiceResourceId = srMap.get('SR_Kavya_Iyer'),
    ServiceTerritoryId = stMap.get('ST_Banjara_Hills'),
    TerritoryType = 'P',
    EffectiveStartDate = startDate,
    OperatingHoursId = ohMap.get('Dr. Kavya Iyer Clinic Hours')
));

members.add(new ServiceTerritoryMember(
    ServiceResourceId = srMap.get('SR_Rohan_Deshpande'),
    ServiceTerritoryId = stMap.get('ST_Banjara_Hills'),
    TerritoryType = 'P',
    EffectiveStartDate = startDate
));

// --- Hyderabad: Jubilee Hills ---
members.add(new ServiceTerritoryMember(
    ServiceResourceId = srMap.get('SR_Vivek_Menon'),
    ServiceTerritoryId = stMap.get('ST_Jubilee_Hills'),
    TerritoryType = 'S',  // Secondary (also at Banjara Hills primary)
    EffectiveStartDate = startDate,
    OperatingHoursId = ohMap.get('Dr. Vivek Menon Clinic Hours')
));

members.add(new ServiceTerritoryMember(
    ServiceResourceId = srMap.get('SR_Priya_Sharma'),
    ServiceTerritoryId = stMap.get('ST_Jubilee_Hills'),
    TerritoryType = 'P',
    EffectiveStartDate = startDate
));

// --- Bengaluru: Indiranagar ---
members.add(new ServiceTerritoryMember(
    ServiceResourceId = srMap.get('SR_Meera_Joseph'),
    ServiceTerritoryId = stMap.get('ST_Indiranagar'),
    TerritoryType = 'P',
    EffectiveStartDate = startDate,
    OperatingHoursId = ohMap.get('Dr. Meera Joseph Clinic Hours')
));

members.add(new ServiceTerritoryMember(
    ServiceResourceId = srMap.get('SR_Arjun_Nair'),
    ServiceTerritoryId = stMap.get('ST_Indiranagar'),
    TerritoryType = 'P',
    EffectiveStartDate = startDate,
    OperatingHoursId = ohMap.get('Dr. Arjun Nair Clinic Hours')
));

members.add(new ServiceTerritoryMember(
    ServiceResourceId = srMap.get('SR_Deepa_Krishnan'),
    ServiceTerritoryId = stMap.get('ST_Indiranagar'),
    TerritoryType = 'P',
    EffectiveStartDate = startDate,
    OperatingHoursId = ohMap.get('Dr. Deepa Krishnan Clinic Hours')
));

// --- Bengaluru: Whitefield ---
members.add(new ServiceTerritoryMember(
    ServiceResourceId = srMap.get('SR_Arjun_Nair'),
    ServiceTerritoryId = stMap.get('ST_Whitefield'),
    TerritoryType = 'S',  // Secondary (primary at Indiranagar)
    EffectiveStartDate = startDate,
    OperatingHoursId = ohMap.get('Dr. Arjun Nair Clinic Hours')
));

// --- Chennai: Nungambakkam ---
members.add(new ServiceTerritoryMember(
    ServiceResourceId = srMap.get('SR_Suresh_Ramachandran'),
    ServiceTerritoryId = stMap.get('ST_Nungambakkam'),
    TerritoryType = 'P',
    EffectiveStartDate = startDate
));

// --- Mumbai: Bandra ---
members.add(new ServiceTerritoryMember(
    ServiceResourceId = srMap.get('SR_Neha_Patil'),
    ServiceTerritoryId = stMap.get('ST_Bandra'),
    TerritoryType = 'P',
    EffectiveStartDate = startDate,
    OperatingHoursId = ohMap.get('Dr. Neha Patil Clinic Hours')
));

// --- Delhi: Saket ---
members.add(new ServiceTerritoryMember(
    ServiceResourceId = srMap.get('SR_Amit_Gupta'),
    ServiceTerritoryId = stMap.get('ST_Saket'),
    TerritoryType = 'P',
    EffectiveStartDate = startDate,
    OperatingHoursId = ohMap.get('Dr. Amit Gupta Clinic Hours')
));

members.add(new ServiceTerritoryMember(
    ServiceResourceId = srMap.get('SR_Shalini_Kapoor'),
    ServiceTerritoryId = stMap.get('ST_Saket'),
    TerritoryType = 'P',
    EffectiveStartDate = startDate
));

insert members;
System.debug('✅ Step 13 Complete: Inserted ' + members.size() + ' territory member assignments');
for (ServiceTerritoryMember stm : members) {
    System.debug('   → Resource: ' + stm.ServiceResourceId + ' → Territory: ' + stm.ServiceTerritoryId + ' (Type: ' + stm.TerritoryType + ')');
}
