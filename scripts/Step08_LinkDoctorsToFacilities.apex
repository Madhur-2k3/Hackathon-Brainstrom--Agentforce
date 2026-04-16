// ============================================================
// STEP 8: Link Doctors to Facilities
// Object: HealthcarePractitionerFacility (Junction)
// Prereq: Steps 2, 6
// ============================================================

// Build facility lookup
Map<String, Id> facilityMap = new Map<String, Id>();
for (HealthcareFacility hf : [SELECT Id, Name FROM HealthcareFacility WHERE Name LIKE 'Onco Global%']) {
    facilityMap.put(hf.Name, hf.Id);
}

// Build doctor Contact lookup (use Contact IDs, not HealthcareProvider IDs)
Map<String, Id> doctorMap = new Map<String, Id>();
for (Contact c : [SELECT Id, FirstName, LastName 
                  FROM Contact 
                  WHERE Email LIKE '%@oncoglobal.in' 
                  AND Title LIKE '%Consultant%']) {
    doctorMap.put(c.FirstName + ' ' + c.LastName, c.Id);
}

System.debug('Facilities: ' + facilityMap.size() + ' | Doctors: ' + doctorMap.size());

List<HealthcarePractitionerFacility> links = new List<HealthcarePractitionerFacility>();

// --- Hyderabad: Banjara Hills Cancer Center ---
links.add(new HealthcarePractitionerFacility(
    Name = 'Dr. Ananya Rao @ Banjara Hills',
    PractitionerId = doctorMap.get('Ananya Rao'),
    HealthcareFacilityId = facilityMap.get('Onco Global Banjara Hills Cancer Center'),
    IsActive = true
));

links.add(new HealthcarePractitionerFacility(
    Name = 'Dr. Vivek Menon @ Banjara Hills',
    PractitionerId = doctorMap.get('Vivek Menon'),
    HealthcareFacilityId = facilityMap.get('Onco Global Banjara Hills Cancer Center'),
    IsActive = true
));

links.add(new HealthcarePractitionerFacility(
    Name = 'Dr. Kavya Iyer @ Banjara Hills',
    PractitionerId = doctorMap.get('Kavya Iyer'),
    HealthcareFacilityId = facilityMap.get('Onco Global Banjara Hills Cancer Center'),
    IsActive = true
));

links.add(new HealthcarePractitionerFacility(
    Name = 'Dr. Rohan Deshpande @ Banjara Hills',
    PractitionerId = doctorMap.get('Rohan Deshpande'),
    HealthcareFacilityId = facilityMap.get('Onco Global Banjara Hills Cancer Center'),
    IsActive = true
));

// --- Hyderabad: Jubilee Hills Day Care ---
links.add(new HealthcarePractitionerFacility(
    Name = 'Dr. Vivek Menon @ Jubilee Hills',
    PractitionerId = doctorMap.get('Vivek Menon'),
    HealthcareFacilityId = facilityMap.get('Onco Global Jubilee Hills Day Care Center'),
    IsActive = true
));

links.add(new HealthcarePractitionerFacility(
    Name = 'Dr. Priya Sharma @ Jubilee Hills',
    PractitionerId = doctorMap.get('Priya Sharma'),
    HealthcareFacilityId = facilityMap.get('Onco Global Jubilee Hills Day Care Center'),
    IsActive = true
));

// --- Bengaluru: Indiranagar Oncology Institute ---
links.add(new HealthcarePractitionerFacility(
    Name = 'Dr. Meera Joseph @ Indiranagar',
    PractitionerId = doctorMap.get('Meera Joseph'),
    HealthcareFacilityId = facilityMap.get('Onco Global Indiranagar Oncology Institute'),
    IsActive = true
));

links.add(new HealthcarePractitionerFacility(
    Name = 'Dr. Arjun Nair @ Indiranagar',
    PractitionerId = doctorMap.get('Arjun Nair'),
    HealthcareFacilityId = facilityMap.get('Onco Global Indiranagar Oncology Institute'),
    IsActive = true
));

links.add(new HealthcarePractitionerFacility(
    Name = 'Dr. Deepa Krishnan @ Indiranagar',
    PractitionerId = doctorMap.get('Deepa Krishnan'),
    HealthcareFacilityId = facilityMap.get('Onco Global Indiranagar Oncology Institute'),
    IsActive = true
));

// --- Bengaluru: Whitefield Cancer Center ---
links.add(new HealthcarePractitionerFacility(
    Name = 'Dr. Arjun Nair @ Whitefield',
    PractitionerId = doctorMap.get('Arjun Nair'),
    HealthcareFacilityId = facilityMap.get('Onco Global Whitefield Cancer Center'),
    IsActive = true
));

// --- Chennai: Nungambakkam Cancer Center ---
links.add(new HealthcarePractitionerFacility(
    Name = 'Dr. Suresh Ramachandran @ Nungambakkam',
    PractitionerId = doctorMap.get('Suresh Ramachandran'),
    HealthcareFacilityId = facilityMap.get('Onco Global Nungambakkam Cancer Center'),
    IsActive = true
));

// --- Mumbai: Bandra Oncology Center ---
links.add(new HealthcarePractitionerFacility(
    Name = 'Dr. Neha Patil @ Bandra',
    PractitionerId = doctorMap.get('Neha Patil'),
    HealthcareFacilityId = facilityMap.get('Onco Global Bandra Oncology Center'),
    IsActive = true
));

// --- Delhi: Saket Cancer Hospital ---
links.add(new HealthcarePractitionerFacility(
    Name = 'Dr. Amit Gupta @ Saket',
    PractitionerId = doctorMap.get('Amit Gupta'),
    HealthcareFacilityId = facilityMap.get('Onco Global Saket Cancer Hospital'),
    IsActive = true
));

links.add(new HealthcarePractitionerFacility(
    Name = 'Dr. Shalini Kapoor @ Saket',
    PractitionerId = doctorMap.get('Shalini Kapoor'),
    HealthcareFacilityId = facilityMap.get('Onco Global Saket Cancer Hospital'),
    IsActive = true
));

insert links;
System.debug('✅ Step 8 Complete: Inserted ' + links.size() + ' practitioner-facility links');
for (HealthcarePractitionerFacility hpf : links) {
    System.debug('   → ' + hpf.Name + ' (Id: ' + hpf.Id + ')');
}
