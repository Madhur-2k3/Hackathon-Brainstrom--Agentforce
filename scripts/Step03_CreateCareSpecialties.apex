// ============================================================
// STEP 3: Create Specialties / Departments
// Object: CareSpecialty
// ============================================================

List<CareSpecialty> specialties = new List<CareSpecialty>();

specialties.add(new CareSpecialty(
    Name = 'Medical Oncology',
    IsActive = true,
    Description = 'Diagnosis and treatment of cancer using chemotherapy, immunotherapy, hormonal therapy, and targeted therapies. The primary specialty for systemic cancer treatment.'
));

specialties.add(new CareSpecialty(
    Name = 'Surgical Oncology',
    IsActive = true,
    Description__c = 'Surgical management of tumors and cancerous tissues. Includes minimally invasive, robotic, and complex oncosurgical procedures.'
));

specialties.add(new CareSpecialty(
    Name = 'Radiation Oncology',
    IsActive = true,
    Description__c = 'Treatment of cancer using high-energy radiation including IMRT, IGRT, stereotactic radiosurgery, and brachytherapy.'
));

specialties.add(new CareSpecialty(
    Name = 'Hemato-Oncology',
    IsActive = true,
    Description = 'Specialized care for blood cancers including leukemia, lymphoma, and myeloma. Includes bone marrow transplant and CAR-T cell therapy.'
));

specialties.add(new CareSpecialty(
    Name = 'Pediatric Oncology',
    IsActive = true,
    Description = 'Cancer care for children and adolescents. Includes age-appropriate treatment protocols and child-friendly care environments.'
));

specialties.add(new CareSpecialty(
    Name = 'Gynecologic Oncology',
    IsActive = true,
    Description = 'Specialized oncology care for cancers of the female reproductive system including cervical, ovarian, uterine, and vulvar cancers.'
));

specialties.add(new CareSpecialty(
    Name = 'Palliative Care',
    IsActive = true,
    Description = 'Holistic supportive care focused on symptom management, pain relief, emotional support, and quality of life for cancer patients and families.'
));

specialties.add(new CareSpecialty(
    Name = 'Onco-Pathology',
    IsActive = true,
    Description = 'Diagnostic specialty for cancer tissue analysis, molecular profiling, biomarker identification, and histopathological evaluation.'
));

specialties.add(new CareSpecialty(
    Name = 'Nuclear Medicine',
    IsActive = true,
    Description = 'Diagnostic imaging and therapeutic procedures using radioactive materials including PET-CT scanning and radioiodine therapy.'
));

// NOTE: If your org does not have Description__c on CareSpecialty, 
// remove those lines. CareSpecialty is a standard object but custom 
// fields depend on your org setup.

insert specialties;
System.debug('✅ Step 3 Complete: Inserted ' + specialties.size() + ' care specialties');
for (CareSpecialty cs : specialties) {
    System.debug('   → ' + cs.Name + ' (Id: ' + cs.Id + ')');
}
