// ============================================================
// STEP 5: Map Visit Types to Specialties
// Object: WorkTypeCareSpecialty (Junction)
// Prereq: Steps 3 & 4
// ============================================================

// Build lookup maps
Map<String, Id> specMap = new Map<String, Id>();
for (CareSpecialty cs : [SELECT Id, Name FROM CareSpecialty WHERE IsActive = true]) {
    specMap.put(cs.Name, cs.Id);
}

Map<String, Id> wtMap = new Map<String, Id>();
for (WorkType wt : [SELECT Id, Name FROM WorkType]) {
    wtMap.put(wt.Name, wt.Id);
}

System.debug('Loaded ' + specMap.size() + ' specialties, ' + wtMap.size() + ' work types');

List<WorkTypeCareSpecialty> mappings = new List<WorkTypeCareSpecialty>();

// New Patient Consultation → multiple specialties
mappings.add(new WorkTypeCareSpecialty(
    Name = 'New Patient Consultation - Medical Oncology',
    WorkTypeId = wtMap.get('New Patient Consultation'),
    CareSpecialtyId = specMap.get('Medical Oncology')
));
mappings.add(new WorkTypeCareSpecialty(
    Name = 'New Patient Consultation - Surgical Oncology',
    WorkTypeId = wtMap.get('New Patient Consultation'),
    CareSpecialtyId = specMap.get('Surgical Oncology')
));
mappings.add(new WorkTypeCareSpecialty(
    Name = 'New Patient Consultation - Hemato-Oncology',
    WorkTypeId = wtMap.get('New Patient Consultation'),
    CareSpecialtyId = specMap.get('Hemato-Oncology')
));
mappings.add(new WorkTypeCareSpecialty(
    Name = 'New Patient Consultation - Gynecologic Oncology',
    WorkTypeId = wtMap.get('New Patient Consultation'),
    CareSpecialtyId = specMap.get('Gynecologic Oncology')
));

// Follow-Up Review → multiple specialties
mappings.add(new WorkTypeCareSpecialty(
    Name = 'Follow-Up Review - Medical Oncology',
    WorkTypeId = wtMap.get('Follow-Up Review'),
    CareSpecialtyId = specMap.get('Medical Oncology')
));
mappings.add(new WorkTypeCareSpecialty(
    Name = 'Follow-Up Review - Surgical Oncology',
    WorkTypeId = wtMap.get('Follow-Up Review'),
    CareSpecialtyId = specMap.get('Surgical Oncology')
));
mappings.add(new WorkTypeCareSpecialty(
    Name = 'Follow-Up Review - Radiation Oncology',
    WorkTypeId = wtMap.get('Follow-Up Review'),
    CareSpecialtyId = specMap.get('Radiation Oncology')
));
mappings.add(new WorkTypeCareSpecialty(
    Name = 'Follow-Up Review - Hemato-Oncology',
    WorkTypeId = wtMap.get('Follow-Up Review'),
    CareSpecialtyId = specMap.get('Hemato-Oncology')
));

// Radiation Planning → Radiation Oncology
mappings.add(new WorkTypeCareSpecialty(
    Name = 'Radiation Planning Session - Radiation Oncology',
    WorkTypeId = wtMap.get('Radiation Planning Session'),
    CareSpecialtyId = specMap.get('Radiation Oncology')
));

// Chemotherapy Infusion → Medical Oncology & Hemato-Oncology
mappings.add(new WorkTypeCareSpecialty(
    Name = 'Chemotherapy Infusion - Medical Oncology',
    WorkTypeId = wtMap.get('Chemotherapy Infusion'),
    CareSpecialtyId = specMap.get('Medical Oncology')
));
mappings.add(new WorkTypeCareSpecialty(
    Name = 'Chemotherapy Infusion - Hemato-Oncology',
    WorkTypeId = wtMap.get('Chemotherapy Infusion'),
    CareSpecialtyId = specMap.get('Hemato-Oncology')
));

// Surgical Consultation → Surgical Oncology & Gynecologic Oncology
mappings.add(new WorkTypeCareSpecialty(
    Name = 'Surgical Consultation - Surgical Oncology',
    WorkTypeId = wtMap.get('Surgical Consultation'),
    CareSpecialtyId = specMap.get('Surgical Oncology')
));
mappings.add(new WorkTypeCareSpecialty(
    Name = 'Surgical Consultation - Gynecologic Oncology',
    WorkTypeId = wtMap.get('Surgical Consultation'),
    CareSpecialtyId = specMap.get('Gynecologic Oncology')
));

// Pediatric Oncology Consultation → Pediatric Oncology
mappings.add(new WorkTypeCareSpecialty(
    Name = 'Pediatric Oncology Consultation - Pediatric Oncology',
    WorkTypeId = wtMap.get('Pediatric Oncology Consultation'),
    CareSpecialtyId = specMap.get('Pediatric Oncology')
));

// Palliative Care Consultation → Palliative Care
mappings.add(new WorkTypeCareSpecialty(
    Name = 'Palliative Care Consultation - Palliative Care',
    WorkTypeId = wtMap.get('Palliative Care Consultation'),
    CareSpecialtyId = specMap.get('Palliative Care')
));

// Second Opinion → multiple specialties
mappings.add(new WorkTypeCareSpecialty(
    Name = 'Second Opinion Consultation - Medical Oncology',
    WorkTypeId = wtMap.get('Second Opinion Consultation'),
    CareSpecialtyId = specMap.get('Medical Oncology')
));
mappings.add(new WorkTypeCareSpecialty(
    Name = 'Second Opinion Consultation - Surgical Oncology',
    WorkTypeId = wtMap.get('Second Opinion Consultation'),
    CareSpecialtyId = specMap.get('Surgical Oncology')
));

// PET-CT Scan → Nuclear Medicine
mappings.add(new WorkTypeCareSpecialty(
    Name = 'PET-CT Scan - Nuclear Medicine',
    WorkTypeId = wtMap.get('PET-CT Scan'),
    CareSpecialtyId = specMap.get('Nuclear Medicine')
));

// Bone Marrow Biopsy → Hemato-Oncology
mappings.add(new WorkTypeCareSpecialty(
    Name = 'Bone Marrow Biopsy - Hemato-Oncology',
    WorkTypeId = wtMap.get('Bone Marrow Biopsy'),
    CareSpecialtyId = specMap.get('Hemato-Oncology')
));

insert mappings;
System.debug('✅ Step 5 Complete: Inserted ' + mappings.size() + ' WorkType ↔ CareSpecialty mappings');
