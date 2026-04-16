// ============================================================
// STEP 1: Create Hospital Organizations (Business Accounts)
// Object: Account (Record Type: Business Account)
// ============================================================
// Run this in Developer Console → Debug → Open Execute Anonymous Window

List<Account> hospitals = new List<Account>();

hospitals.add(new Account(
    Name = 'Onco Global Hyderabad',
    BillingStreet = 'Road No. 12, Banjara Hills',
    BillingCity = 'Hyderabad',
    BillingState = 'Telangana',
    BillingPostalCode = '500034',
    BillingCountry = 'India',
    Phone = '+91-40-6789-0001',
    Website = 'https://www.oncoglobal.in/hyderabad',
    Description = 'Onco Global Cancer Care Network - Hyderabad Region. Flagship hub covering Telangana and Andhra Pradesh with 3 care-delivery sites.',
    Industry = 'Healthcare'
));

hospitals.add(new Account(
    Name = 'Onco Global Bengaluru',
    BillingStreet = '100 Feet Road, Indiranagar',
    BillingCity = 'Bengaluru',
    BillingState = 'Karnataka',
    BillingPostalCode = '560038',
    BillingCountry = 'India',
    Phone = '+91-80-6789-0002',
    Website = 'https://www.oncoglobal.in/bengaluru',
    Description = 'Onco Global Cancer Care Network - Bengaluru Region. Comprehensive oncology hub serving Karnataka with 2 care-delivery sites.',
    Industry = 'Healthcare'
));

hospitals.add(new Account(
    Name = 'Onco Global Chennai',
    BillingStreet = 'Anna Salai, Nungambakkam',
    BillingCity = 'Chennai',
    BillingState = 'Tamil Nadu',
    BillingPostalCode = '600034',
    BillingCountry = 'India',
    Phone = '+91-44-6789-0003',
    Website = 'https://www.oncoglobal.in/chennai',
    Description = 'Onco Global Cancer Care Network - Chennai Region. Full-service oncology hub for Tamil Nadu.',
    Industry = 'Healthcare'
));

hospitals.add(new Account(
    Name = 'Onco Global Mumbai',
    BillingStreet = 'Linking Road, Bandra West',
    BillingCity = 'Mumbai',
    BillingState = 'Maharashtra',
    BillingPostalCode = '400050',
    BillingCountry = 'India',
    Phone = '+91-22-6789-0004',
    Website = 'https://www.oncoglobal.in/mumbai',
    Description = 'Onco Global Cancer Care Network - Mumbai Region. Major oncology center serving western India.',
    Industry = 'Healthcare'
));

hospitals.add(new Account(
    Name = 'Onco Global Delhi',
    BillingStreet = 'Saket District Centre',
    BillingCity = 'New Delhi',
    BillingState = 'Delhi',
    BillingPostalCode = '110017',
    BillingCountry = 'India',
    Phone = '+91-11-6789-0005',
    Website = 'https://www.oncoglobal.in/delhi',
    Description = 'Onco Global Cancer Care Network - Delhi NCR Region. Serving North India with advanced cancer care.',
    Industry = 'Healthcare'
));

insert hospitals;
System.debug('✅ Step 1 Complete: Inserted ' + hospitals.size() + ' hospital organizations');
for (Account a : hospitals) {
    System.debug('   → ' + a.Name + ' (Id: ' + a.Id + ')');
}
