// ============================================================
// STEP 9: Link Doctor-at-Facility to Specialty
// Object: CareProviderFacilitySpecialty (Junction)
// Prereq: Steps 3, 8
// ============================================================

// Build lookup maps
Map<String, Id> hpfMap = new Map<String, Id>();
for (HealthcarePractitionerFacility hpf : [SELECT Id, Name FROM HealthcarePractitionerFacility WHERE IsActive = true]) {
    hpfMap.put(hpf.Name, hpf.Id);
}

Map<String, Id> specMap = new Map<String, Id>();
for (CareSpecialty cs : [SELECT Id, Name FROM CareSpecialty WHERE IsActive = true]) {
    specMap.put(cs.Name, cs.Id);
}

System.debug('HPF records: ' + hpfMap.size() + ' | Specialties: ' + specMap.size());

List<CareProviderFacilitySpecialty> cpfsRecords = new List<CareProviderFacilitySpecialty>();

// Dr. Ananya Rao at Banjara Hills → Medical Oncology
cpfsRecords.add(new CareProviderFacilitySpecialty(
    Name = 'Dr. Ananya Rao - Medical Oncology @ Banjara Hills',
    PractitionerFacilityId = hpfMap.get('Dr. Ananya Rao @ Banjara Hills'),
    SpecialtyId = specMap.get('Medical Oncology'),
    IsActive = true
));

// Dr. Vivek Menon at Banjara Hills → Surgical Oncology
cpfsRecords.add(new CareProviderFacilitySpecialty(
    Name = 'Dr. Vivek Menon - Surgical Oncology @ Banjara Hills',
    PractitionerFacilityId = hpfMap.get('Dr. Vivek Menon @ Banjara Hills'),
    SpecialtyId = specMap.get('Surgical Oncology'),
    IsActive = true
));

// Dr. Vivek Menon at Jubilee Hills → Surgical Oncology
cpfsRecords.add(new CareProviderFacilitySpecialty(
    Name = 'Dr. Vivek Menon - Surgical Oncology @ Jubilee Hills',
    PractitionerFacilityId = hpfMap.get('Dr. Vivek Menon @ Jubilee Hills'),
    SpecialtyId = specMap.get('Surgical Oncology'),
    IsActive = true
));

// Dr. Kavya Iyer at Banjara Hills → Radiation Oncology
cpfsRecords.add(new CareProviderFacilitySpecialty(
    Name = 'Dr. Kavya Iyer - Radiation Oncology @ Banjara Hills',
    PractitionerFacilityId = hpfMap.get('Dr. Kavya Iyer @ Banjara Hills'),
    SpecialtyId = specMap.get('Radiation Oncology'),
    IsActive = true
));

// Dr. Rohan Deshpande at Banjara Hills → Hemato-Oncology
cpfsRecords.add(new CareProviderFacilitySpecialty(
    Name = 'Dr. Rohan Deshpande - Hemato-Oncology @ Banjara Hills',
    PractitionerFacilityId = hpfMap.get('Dr. Rohan Deshpande @ Banjara Hills'),
    SpecialtyId = specMap.get('Hemato-Oncology'),
    IsActive = true
));

// Dr. Priya Sharma at Jubilee Hills → Palliative Care
cpfsRecords.add(new CareProviderFacilitySpecialty(
    Name = 'Dr. Priya Sharma - Palliative Care @ Jubilee Hills',
    PractitionerFacilityId = hpfMap.get('Dr. Priya Sharma @ Jubilee Hills'),
    SpecialtyId = specMap.get('Palliative Care'),
    IsActive = true
));

// Dr. Meera Joseph at Indiranagar → Gynecologic Oncology
cpfsRecords.add(new CareProviderFacilitySpecialty(
    Name = 'Dr. Meera Joseph - Gynecologic Oncology @ Indiranagar',
    PractitionerFacilityId = hpfMap.get('Dr. Meera Joseph @ Indiranagar'),
    SpecialtyId = specMap.get('Gynecologic Oncology'),
    IsActive = true
));

// Dr. Arjun Nair at Indiranagar → Medical Oncology
cpfsRecords.add(new CareProviderFacilitySpecialty(
    Name = 'Dr. Arjun Nair - Medical Oncology @ Indiranagar',
    PractitionerFacilityId = hpfMap.get('Dr. Arjun Nair @ Indiranagar'),
    SpecialtyId = specMap.get('Medical Oncology'),
    IsActive = true
));

// Dr. Arjun Nair at Whitefield → Medical Oncology
cpfsRecords.add(new CareProviderFacilitySpecialty(
    Name = 'Dr. Arjun Nair - Medical Oncology @ Whitefield',
    PractitionerFacilityId = hpfMap.get('Dr. Arjun Nair @ Whitefield'),
    SpecialtyId = specMap.get('Medical Oncology'),
    IsActive = true
));

// Dr. Deepa Krishnan at Indiranagar → Pediatric Oncology
cpfsRecords.add(new CareProviderFacilitySpecialty(
    Name = 'Dr. Deepa Krishnan - Pediatric Oncology @ Indiranagar',
    PractitionerFacilityId = hpfMap.get('Dr. Deepa Krishnan @ Indiranagar'),
    SpecialtyId = specMap.get('Pediatric Oncology'),
    IsActive = true
));

// Dr. Suresh Ramachandran at Nungambakkam → Surgical Oncology
cpfsRecords.add(new CareProviderFacilitySpecialty(
    Name = 'Dr. Suresh R - Surgical Oncology @ Nungambakkam',
    PractitionerFacilityId = hpfMap.get('Dr. Suresh Ramachandran @ Nungambakkam'),
    SpecialtyId = specMap.get('Surgical Oncology'),
    IsActive = true
));

// Dr. Neha Patil at Bandra → Medical Oncology
cpfsRecords.add(new CareProviderFacilitySpecialty(
    Name = 'Dr. Neha Patil - Medical Oncology @ Bandra',
    PractitionerFacilityId = hpfMap.get('Dr. Neha Patil @ Bandra'),
    SpecialtyId = specMap.get('Medical Oncology'),
    IsActive = true
));

// Dr. Amit Gupta at Saket → Radiation Oncology
cpfsRecords.add(new CareProviderFacilitySpecialty(
    Name = 'Dr. Amit Gupta - Radiation Oncology @ Saket',
    PractitionerFacilityId = hpfMap.get('Dr. Amit Gupta @ Saket'),
    SpecialtyId = specMap.get('Radiation Oncology'),
    IsActive = true
));

// Dr. Shalini Kapoor at Saket → Nuclear Medicine
cpfsRecords.add(new CareProviderFacilitySpecialty(
    Name = 'Dr. Shalini Kapoor - Nuclear Medicine @ Saket',
    PractitionerFacilityId = hpfMap.get('Dr. Shalini Kapoor @ Saket'),
    SpecialtyId = specMap.get('Nuclear Medicine'),
    IsActive = true
));

insert cpfsRecords;
System.debug('✅ Step 9 Complete: Inserted ' + cpfsRecords.size() + ' provider-facility-specialty links');
for (CareProviderFacilitySpecialty cpfs : cpfsRecords) {
    System.debug('   → ' + cpfs.Name + ' (Id: ' + cpfs.Id + ')');
}
