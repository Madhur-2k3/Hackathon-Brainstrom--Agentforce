// ============================================================
// STEP 16 & 17: Create Caregiver Contacts & Link to Patients
// Objects: Contact + AccountContactRelation
// Prereq: Step 15
// ============================================================

// Look up patient person accounts
Map<String, Id> patientMap = new Map<String, Id>();
for (Account pa : [SELECT Id, FirstName, LastName 
                   FROM Account 
                   WHERE PersonEmail LIKE '%@email.com' 
                   AND IsPersonAccount = true]) {
    patientMap.put(pa.FirstName + ' ' + pa.LastName, pa.Id);
}
System.debug('Found ' + patientMap.size() + ' patients');

// ---- STEP 16: Create Caregiver Contacts ----
List<Contact> caregivers = new List<Contact>();

// Use a generic account for caregiver contacts (or create one)
// First, let's check if we have a suitable account
Account caregiverOrg;
List<Account> existingCaregiverOrg = [SELECT Id FROM Account WHERE Name = 'Onco Global Caregivers' LIMIT 1];
if (existingCaregiverOrg.isEmpty()) {
    caregiverOrg = new Account(Name = 'Onco Global Caregivers', Description = 'Placeholder account for caregiver contacts');
    insert caregiverOrg;
} else {
    caregiverOrg = existingCaregiverOrg[0];
}

caregivers.add(new Contact(
    FirstName = 'Ritu',
    LastName = 'Sharma',
    AccountId = caregiverOrg.Id,
    Phone = '+91-98765-20001',
    Email = 'ritu.sharma.cg@email.com',
    MailingCity = 'Hyderabad',
    MailingState = 'Telangana',
    MailingCountry = 'India',
    Description = 'Primary caregiver for Rajesh Kumar. Relationship: Spouse. Available for appointment coordination and treatment discussions.'
));

caregivers.add(new Contact(
    FirstName = 'Sunita',
    LastName = 'Thomas CG',
    AccountId = caregiverOrg.Id,
    Phone = '+91-98765-20002',
    Email = 'sunita.thomas.cg@email.com',
    MailingCity = 'Bengaluru',
    MailingState = 'Karnataka',
    MailingCountry = 'India',
    Description = 'Caregiver contact record for self-managing patient Sunita Thomas.'
));

caregivers.add(new Contact(
    FirstName = 'Mohan',
    LastName = 'Murthy',
    AccountId = caregiverOrg.Id,
    Phone = '+91-98765-20003',
    Email = 'mohan.murthy.cg@email.com',
    MailingCity = 'Bengaluru',
    MailingState = 'Karnataka',
    MailingCountry = 'India',
    Description = 'Primary caregiver for Anand Murthy (pediatric patient). Relationship: Father. Authorized to make all treatment and appointment decisions.'
));

caregivers.add(new Contact(
    FirstName = 'Kavita',
    LastName = 'Verma',
    AccountId = caregiverOrg.Id,
    Phone = '+91-98765-20004',
    Email = 'kavita.verma.cg@email.com',
    MailingCity = 'Hyderabad',
    MailingState = 'Telangana',
    MailingCountry = 'India',
    Description = 'Caregiver for Asha Verma. Relationship: Daughter. Helps with appointment scheduling and follow-up coordination.'
));

caregivers.add(new Contact(
    FirstName = 'Anjali',
    LastName = 'Saxena',
    AccountId = caregiverOrg.Id,
    Phone = '+91-98765-20005',
    Email = 'anjali.saxena.cg@email.com',
    MailingCity = 'New Delhi',
    MailingState = 'Delhi',
    MailingCountry = 'India',
    Description = 'Caregiver for Neeraj Saxena. Relationship: Spouse. Accompanies patient for all treatment sessions.'
));

insert caregivers;
System.debug('✅ Step 16 Complete: Inserted ' + caregivers.size() + ' caregiver contacts');

// ---- STEP 17: Link Caregivers to Patients via AccountContactRelation ----
Map<String, Id> cgMap = new Map<String, Id>();
for (Contact cg : caregivers) {
    cgMap.put(cg.FirstName + ' ' + cg.LastName, cg.Id);
}

List<AccountContactRelation> relations = new List<AccountContactRelation>();

// Ritu Sharma → Rajesh Kumar (Spouse/Caregiver)
relations.add(new AccountContactRelation(
    AccountId = patientMap.get('Rajesh Kumar'),
    ContactId = cgMap.get('Ritu Sharma'),
    Roles = 'Caregiver',
    IsActive = true
));

// Mohan Murthy → Anand Murthy (Father/Guardian)
relations.add(new AccountContactRelation(
    AccountId = patientMap.get('Anand Murthy'),
    ContactId = cgMap.get('Mohan Murthy'),
    Roles = 'Caregiver',
    IsActive = true
));

// Kavita Verma → Asha Verma (Daughter/Caregiver)
relations.add(new AccountContactRelation(
    AccountId = patientMap.get('Asha Verma'),
    ContactId = cgMap.get('Kavita Verma'),
    Roles = 'Caregiver',
    IsActive = true
));

// Anjali Saxena → Neeraj Saxena (Spouse/Caregiver)
relations.add(new AccountContactRelation(
    AccountId = patientMap.get('Neeraj Saxena'),
    ContactId = cgMap.get('Anjali Saxena'),
    Roles = 'Caregiver',
    IsActive = true
));

insert relations;
System.debug('✅ Step 17 Complete: Inserted ' + relations.size() + ' caregiver-patient relationships');
for (AccountContactRelation acr : relations) {
    System.debug('   → Contact: ' + acr.ContactId + ' → Patient Account: ' + acr.AccountId + ' (Role: ' + acr.Roles + ')');
}
