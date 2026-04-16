// ============================================================
// STEP 6: Create Doctor Profile Records (Contacts)
// Object: Contact
// ============================================================

// Get a default account to associate contacts with (use Hyderabad org)
Id defaultAccountId = [SELECT Id FROM Account WHERE Name = 'Onco Global Hyderabad' LIMIT 1].Id;
Id blrAccountId = [SELECT Id FROM Account WHERE Name = 'Onco Global Bengaluru' LIMIT 1].Id;
Id chenAccountId = [SELECT Id FROM Account WHERE Name = 'Onco Global Chennai' LIMIT 1].Id;
Id mumAccountId = [SELECT Id FROM Account WHERE Name = 'Onco Global Mumbai' LIMIT 1].Id;
Id delAccountId = [SELECT Id FROM Account WHERE Name = 'Onco Global Delhi' LIMIT 1].Id;

List<Contact> doctors = new List<Contact>();

// --- Hyderabad Doctors ---
doctors.add(new Contact(
    FirstName = 'Ananya',
    LastName = 'Rao',
    Salutation = 'Dr.',
    Title = 'Senior Consultant - Medical Oncology',
    AccountId = defaultAccountId,
    Phone = '+91-98765-00001',
    Email = 'dr.ananya.rao@oncoglobal.in',
    MailingCity = 'Hyderabad',
    MailingState = 'Telangana',
    MailingCountry = 'India',
    Description = 'MBBS, MD (Internal Medicine), DM (Medical Oncology) from AIIMS Delhi. 15+ years of experience in solid tumor management. Specializes in breast and lung cancers. Published 40+ papers in international oncology journals.'
));

doctors.add(new Contact(
    FirstName = 'Vivek',
    LastName = 'Menon',
    Salutation = 'Dr.',
    Title = 'Senior Consultant - Surgical Oncology',
    AccountId = defaultAccountId,
    Phone = '+91-98765-00002',
    Email = 'dr.vivek.menon@oncoglobal.in',
    MailingCity = 'Hyderabad',
    MailingState = 'Telangana',
    MailingCountry = 'India',
    Description = 'MBBS, MS (General Surgery), MCh (Surgical Oncology) from Tata Memorial Hospital. Expert in minimally invasive and robotic oncosurgery. 12+ years of experience with 2000+ cancer surgeries.'
));

doctors.add(new Contact(
    FirstName = 'Kavya',
    LastName = 'Iyer',
    Salutation = 'Dr.',
    Title = 'Consultant - Radiation Oncology',
    AccountId = defaultAccountId,
    Phone = '+91-98765-00003',
    Email = 'dr.kavya.iyer@oncoglobal.in',
    MailingCity = 'Hyderabad',
    MailingState = 'Telangana',
    MailingCountry = 'India',
    Description = 'MBBS, MD (Radiation Oncology) from PGIMER Chandigarh. Specializes in IMRT, IGRT, and stereotactic radiosurgery. 10 years of experience in precision radiation therapy for brain and head-neck cancers.'
));

doctors.add(new Contact(
    FirstName = 'Rohan',
    LastName = 'Deshpande',
    Salutation = 'Dr.',
    Title = 'Consultant - Hemato-Oncology',
    AccountId = defaultAccountId,
    Phone = '+91-98765-00004',
    Email = 'dr.rohan.deshpande@oncoglobal.in',
    MailingCity = 'Hyderabad',
    MailingState = 'Telangana',
    MailingCountry = 'India',
    Description = 'MBBS, MD (Pathology), DM (Clinical Hematology) from CMC Vellore. Expertise in bone marrow transplantation and CAR-T cell therapy. 8 years of experience in blood cancer management.'
));

doctors.add(new Contact(
    FirstName = 'Priya',
    LastName = 'Sharma',
    Salutation = 'Dr.',
    Title = 'Consultant - Palliative Care',
    AccountId = defaultAccountId,
    Phone = '+91-98765-00005',
    Email = 'dr.priya.sharma@oncoglobal.in',
    MailingCity = 'Hyderabad',
    MailingState = 'Telangana',
    MailingCountry = 'India',
    Description = 'MBBS, MD (Anesthesia), Fellowship in Palliative Medicine from IAPC. Focuses on pain management, symptom control, and holistic cancer patient support. 10 years of experience.'
));

// --- Bengaluru Doctors ---
doctors.add(new Contact(
    FirstName = 'Meera',
    LastName = 'Joseph',
    Salutation = 'Dr.',
    Title = 'Senior Consultant - Gynecologic Oncology',
    AccountId = blrAccountId,
    Phone = '+91-98765-00006',
    Email = 'dr.meera.joseph@oncoglobal.in',
    MailingCity = 'Bengaluru',
    MailingState = 'Karnataka',
    MailingCountry = 'India',
    Description = 'MBBS, MS (OBG), MCh (Gynecologic Oncology) from Kidwai Institute. 14 years of experience in cervical, ovarian, and uterine cancer management. Pioneer in fertility-preserving oncosurgery.'
));

doctors.add(new Contact(
    FirstName = 'Arjun',
    LastName = 'Nair',
    Salutation = 'Dr.',
    Title = 'Consultant - Medical Oncology',
    AccountId = blrAccountId,
    Phone = '+91-98765-00007',
    Email = 'dr.arjun.nair@oncoglobal.in',
    MailingCity = 'Bengaluru',
    MailingState = 'Karnataka',
    MailingCountry = 'India',
    Description = 'MBBS, MD (General Medicine), DM (Medical Oncology) from JIPMER. Specializes in GI and genitourinary cancers. Active in clinical trials for immunotherapy. 9 years of experience.'
));

doctors.add(new Contact(
    FirstName = 'Deepa',
    LastName = 'Krishnan',
    Salutation = 'Dr.',
    Title = 'Consultant - Pediatric Oncology',
    AccountId = blrAccountId,
    Phone = '+91-98765-00008',
    Email = 'dr.deepa.krishnan@oncoglobal.in',
    MailingCity = 'Bengaluru',
    MailingState = 'Karnataka',
    MailingCountry = 'India',
    Description = 'MBBS, MD (Pediatrics), DM (Pediatric Oncology) from St. Johns Hospital. Expert in childhood leukemia and solid tumors. 11 years of experience with child-friendly treatment approaches.'
));

// --- Chennai Doctor ---
doctors.add(new Contact(
    FirstName = 'Suresh',
    LastName = 'Ramachandran',
    Salutation = 'Dr.',
    Title = 'Senior Consultant - Surgical Oncology',
    AccountId = chenAccountId,
    Phone = '+91-98765-00009',
    Email = 'dr.suresh.r@oncoglobal.in',
    MailingCity = 'Chennai',
    MailingState = 'Tamil Nadu',
    MailingCountry = 'India',
    Description = 'MBBS, MS, MCh (Surgical Oncology) from Cancer Institute Adyar. 18 years of experience in head-neck and GI cancer surgeries. Performs 500+ surgeries per year.'
));

// --- Mumbai Doctor ---
doctors.add(new Contact(
    FirstName = 'Neha',
    LastName = 'Patil',
    Salutation = 'Dr.',
    Title = 'Senior Consultant - Medical Oncology',
    AccountId = mumAccountId,
    Phone = '+91-98765-00010',
    Email = 'dr.neha.patil@oncoglobal.in',
    MailingCity = 'Mumbai',
    MailingState = 'Maharashtra',
    MailingCountry = 'India',
    Description = 'MBBS, MD, DM (Medical Oncology) from Tata Memorial Hospital. 16 years of experience specializing in breast cancer and precision oncology. Leads the clinical trials program.'
));

// --- Delhi Doctor ---
doctors.add(new Contact(
    FirstName = 'Amit',
    LastName = 'Gupta',
    Salutation = 'Dr.',
    Title = 'Senior Consultant - Radiation Oncology',
    AccountId = delAccountId,
    Phone = '+91-98765-00011',
    Email = 'dr.amit.gupta@oncoglobal.in',
    MailingCity = 'New Delhi',
    MailingState = 'Delhi',
    MailingCountry = 'India',
    Description = 'MBBS, MD (Radiation Oncology) from AIIMS Delhi. 17 years of experience. Expert in CyberKnife radiosurgery and proton therapy. Trained at MD Anderson Cancer Center, USA.'
));

doctors.add(new Contact(
    FirstName = 'Shalini',
    LastName = 'Kapoor',
    Salutation = 'Dr.',
    Title = 'Consultant - Nuclear Medicine',
    AccountId = delAccountId,
    Phone = '+91-98765-00012',
    Email = 'dr.shalini.kapoor@oncoglobal.in',
    MailingCity = 'New Delhi',
    MailingState = 'Delhi',
    MailingCountry = 'India',
    Description = 'MBBS, MD (Nuclear Medicine) from Delhi University. Specialist in PET-CT imaging, radioiodine therapy, and molecular imaging for cancer. 7 years of experience.'
));

insert doctors;
System.debug('✅ Step 6 Complete: Inserted ' + doctors.size() + ' doctor contacts');
for (Contact c : doctors) {
    System.debug('   → Dr. ' + c.FirstName + ' ' + c.LastName + ' | ' + c.Title + ' (Id: ' + c.Id + ')');
}
