// ============================================================
// STEP 7: Create Healthcare Provider records for each doctor
// Object: HealthcareProvider
// Prereq: Step 6 (Doctor Contacts must exist)
// ============================================================

// Look up doctor contacts
Map<String, Contact> doctorMap = new Map<String, Contact>();
for (Contact c : [SELECT Id, FirstName, LastName, Title 
                  FROM Contact 
                  WHERE Email LIKE '%@oncoglobal.in' 
                  AND Title LIKE '%Consultant%'
                  ORDER BY LastName]) {
    String key = c.FirstName + ' ' + c.LastName;
    doctorMap.put(key, c);
}
System.debug('Found ' + doctorMap.size() + ' doctor contacts');

List<HealthcareProvider> providers = new List<HealthcareProvider>();

providers.add(new HealthcareProvider(
    Name = 'Dr. Ananya Rao - Medical Oncology',
    PractitionerId = doctorMap.get('Ananya Rao').Id,
    IsActive = true,
    Status = 'Active'
));

providers.add(new HealthcareProvider(
    Name = 'Dr. Vivek Menon - Surgical Oncology',
    PractitionerId = doctorMap.get('Vivek Menon').Id,
    IsActive = true,
    Status = 'Active'
));

providers.add(new HealthcareProvider(
    Name = 'Dr. Kavya Iyer - Radiation Oncology',
    PractitionerId = doctorMap.get('Kavya Iyer').Id,
    IsActive = true,
    Status = 'Active'
));

providers.add(new HealthcareProvider(
    Name = 'Dr. Rohan Deshpande - Hemato-Oncology',
    PractitionerId = doctorMap.get('Rohan Deshpande').Id,
    IsActive = true,
    Status = 'Active'
));

providers.add(new HealthcareProvider(
    Name = 'Dr. Priya Sharma - Palliative Care',
    PractitionerId = doctorMap.get('Priya Sharma').Id,
    IsActive = true,
    Status = 'Active'
));

providers.add(new HealthcareProvider(
    Name = 'Dr. Meera Joseph - Gynecologic Oncology',
    PractitionerId = doctorMap.get('Meera Joseph').Id,
    IsActive = true,
    Status = 'Active'
));

providers.add(new HealthcareProvider(
    Name = 'Dr. Arjun Nair - Medical Oncology',
    PractitionerId = doctorMap.get('Arjun Nair').Id,
    IsActive = true,
    Status = 'Active'
));

providers.add(new HealthcareProvider(
    Name = 'Dr. Deepa Krishnan - Pediatric Oncology',
    PractitionerId = doctorMap.get('Deepa Krishnan').Id,
    IsActive = true,
    Status = 'Active'
));

providers.add(new HealthcareProvider(
    Name = 'Dr. Suresh Ramachandran - Surgical Oncology',
    PractitionerId = doctorMap.get('Suresh Ramachandran').Id,
    IsActive = true,
    Status = 'Active'
));

providers.add(new HealthcareProvider(
    Name = 'Dr. Neha Patil - Medical Oncology',
    PractitionerId = doctorMap.get('Neha Patil').Id,
    IsActive = true,
    Status = 'Active'
));

providers.add(new HealthcareProvider(
    Name = 'Dr. Amit Gupta - Radiation Oncology',
    PractitionerId = doctorMap.get('Amit Gupta').Id,
    IsActive = true,
    Status = 'Active'
));

providers.add(new HealthcareProvider(
    Name = 'Dr. Shalini Kapoor - Nuclear Medicine',
    PractitionerId = doctorMap.get('Shalini Kapoor').Id,
    IsActive = true,
    Status = 'Active'
));

insert providers;
System.debug('✅ Step 7 Complete: Inserted ' + providers.size() + ' healthcare provider records');
for (HealthcareProvider hp : providers) {
    System.debug('   → ' + hp.Name + ' (Id: ' + hp.Id + ')');
}
