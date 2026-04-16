// ============================================================
// STEP 15: Create Patient Master Data (Person Accounts)
// Object: Account (Record Type: Person Account)
// ============================================================
// NOTE: Person Accounts must be enabled in your org.
// If using standard Accounts + Contacts, modify accordingly.

// Get the Person Account record type
Id personAcctRT = Schema.SObjectType.Account.getRecordTypeInfosByDeveloperName()
    .get('PersonAccount').getRecordTypeId();

// If 'PersonAccount' doesn't match, try checking available RT names:
// for (Schema.RecordTypeInfo rti : Schema.SObjectType.Account.getRecordTypeInfosByDeveloperName().values()) {
//     System.debug('RT: ' + rti.getDeveloperName() + ' → ' + rti.getRecordTypeId());
// }

List<Account> patients = new List<Account>();

// --- Hyderabad Patients ---
patients.add(new Account(
    RecordTypeId = personAcctRT,
    FirstName = 'Asha',
    LastName = 'Verma',
    PersonEmail = 'asha.verma@email.com',
    PersonMobilePhone = '+91-90001-10001',
    Phone = '+91-40-2345-6001',
    BillingCity = 'Hyderabad',
    BillingState = 'Telangana',
    BillingCountry = 'India',
    BillingPostalCode = '500034',
    Description = 'Registered patient. Age: 52. Diagnosed with Stage II Breast Cancer. Under treatment with Dr. Ananya Rao at Banjara Hills. Preferred language: English/Hindi.'
));

patients.add(new Account(
    RecordTypeId = personAcctRT,
    FirstName = 'Rajesh',
    LastName = 'Kumar',
    PersonEmail = 'rajesh.kumar@email.com',
    PersonMobilePhone = '+91-90001-10002',
    Phone = '+91-40-2345-6002',
    BillingCity = 'Hyderabad',
    BillingState = 'Telangana',
    BillingCountry = 'India',
    BillingPostalCode = '500033',
    Description = 'Registered patient. Age: 45. Post-surgery follow-up for colon cancer. Under care of Dr. Vivek Menon. Preferred language: Hindi/Telugu.'
));

patients.add(new Account(
    RecordTypeId = personAcctRT,
    FirstName = 'Lakshmi',
    LastName = 'Reddy',
    PersonEmail = 'lakshmi.reddy@email.com',
    PersonMobilePhone = '+91-90001-10003',
    Phone = '+91-40-2345-6003',
    BillingCity = 'Hyderabad',
    BillingState = 'Telangana',
    BillingCountry = 'India',
    BillingPostalCode = '500081',
    Description = 'Registered patient. Age: 60. Undergoing radiation therapy for throat cancer. Under Dr. Kavya Iyer. Preferred language: Telugu/English.'
));

patients.add(new Account(
    RecordTypeId = personAcctRT,
    FirstName = 'Mohammed',
    LastName = 'Hussain',
    PersonEmail = 'mohammed.hussain@email.com',
    PersonMobilePhone = '+91-90001-10004',
    Phone = '+91-40-2345-6004',
    BillingCity = 'Hyderabad',
    BillingState = 'Telangana',
    BillingCountry = 'India',
    BillingPostalCode = '500034',
    Description = 'Registered patient. Age: 38. Diagnosed with Non-Hodgkin Lymphoma. Under hemato-oncology care of Dr. Rohan Deshpande. Preferred language: Urdu/Hindi.'
));

// --- Bengaluru Patients ---
patients.add(new Account(
    RecordTypeId = personAcctRT,
    FirstName = 'Sunita',
    LastName = 'Thomas',
    PersonEmail = 'sunita.thomas@email.com',
    PersonMobilePhone = '+91-90001-10005',
    Phone = '+91-80-2345-6005',
    BillingCity = 'Bengaluru',
    BillingState = 'Karnataka',
    BillingCountry = 'India',
    BillingPostalCode = '560038',
    Description = 'Registered patient. Age: 47. Diagnosed with ovarian cancer. Under care of Dr. Meera Joseph at Indiranagar. Preferred language: English/Malayalam.'
));

patients.add(new Account(
    RecordTypeId = personAcctRT,
    FirstName = 'Karthik',
    LastName = 'Gowda',
    PersonEmail = 'karthik.gowda@email.com',
    PersonMobilePhone = '+91-90001-10006',
    Phone = '+91-80-2345-6006',
    BillingCity = 'Bengaluru',
    BillingState = 'Karnataka',
    BillingCountry = 'India',
    BillingPostalCode = '560066',
    Description = 'Registered patient. Age: 55. Stomach cancer follow-up. Under Dr. Arjun Nair. Preferred language: Kannada/English.'
));

patients.add(new Account(
    RecordTypeId = personAcctRT,
    FirstName = 'Anand',
    LastName = 'Murthy',
    PersonEmail = 'anand.murthy@email.com',
    PersonMobilePhone = '+91-90001-10007',
    Phone = '+91-80-2345-6007',
    BillingCity = 'Bengaluru',
    BillingState = 'Karnataka',
    BillingCountry = 'India',
    BillingPostalCode = '560038',
    Description = 'Registered patient. Age: 8. Pediatric leukemia patient. Under Dr. Deepa Krishnan at Indiranagar. Guardian: Father (Mohan Murthy). Preferred language: Kannada.'
));

// --- Chennai Patient ---
patients.add(new Account(
    RecordTypeId = personAcctRT,
    FirstName = 'Priya',
    LastName = 'Rajan',
    PersonEmail = 'priya.rajan@email.com',
    PersonMobilePhone = '+91-90001-10008',
    Phone = '+91-44-2345-6008',
    BillingCity = 'Chennai',
    BillingState = 'Tamil Nadu',
    BillingCountry = 'India',
    BillingPostalCode = '600034',
    Description = 'Registered patient. Age: 50. Head and neck cancer, post-surgery. Under Dr. Suresh Ramachandran. Preferred language: Tamil/English.'
));

// --- Mumbai Patient ---
patients.add(new Account(
    RecordTypeId = personAcctRT,
    FirstName = 'Deepak',
    LastName = 'Joshi',
    PersonEmail = 'deepak.joshi@email.com',
    PersonMobilePhone = '+91-90001-10009',
    Phone = '+91-22-2345-6009',
    BillingCity = 'Mumbai',
    BillingState = 'Maharashtra',
    BillingCountry = 'India',
    BillingPostalCode = '400050',
    Description = 'Registered patient. Age: 42. Triple-negative breast cancer clinical trial participant. Under Dr. Neha Patil at Bandra. Preferred language: Marathi/Hindi.'
));

// --- Delhi Patient ---
patients.add(new Account(
    RecordTypeId = personAcctRT,
    FirstName = 'Neeraj',
    LastName = 'Saxena',
    PersonEmail = 'neeraj.saxena@email.com',
    PersonMobilePhone = '+91-90001-10010',
    Phone = '+91-11-2345-6010',
    BillingCity = 'New Delhi',
    BillingState = 'Delhi',
    BillingCountry = 'India',
    BillingPostalCode = '110017',
    Description = 'Registered patient. Age: 63. Lung cancer under CyberKnife treatment. Under Dr. Amit Gupta at Saket. Preferred language: Hindi/English.'
));

insert patients;
System.debug('✅ Step 15 Complete: Inserted ' + patients.size() + ' patient person accounts');
for (Account pa : patients) {
    System.debug('   → ' + pa.FirstName + ' ' + pa.LastName + ' | ' + pa.PersonMobilePhone + ' (Id: ' + pa.Id + ')');
}
