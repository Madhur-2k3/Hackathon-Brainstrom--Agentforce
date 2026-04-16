// ============================================================
// STEP 12: Create Schedulable Doctor Resources
// Object: ServiceResource
// NOTE: ServiceResource requires RelatedRecordId (User ID).
//       Salesforce enforces one ServiceResource per User.
//       For the hackathon, we link each to the running admin user.
//       If uniqueness errors occur, see Option B below.
// ============================================================

// ---- OPTION A: Try linking all to the current user ----
// This works if your org allows multiple resources per user.

Id currentUserId = UserInfo.getUserId();

List<ServiceResource> resources = new List<ServiceResource>();

resources.add(new ServiceResource(
    Name = 'SR_Ananya_Rao',
    RelatedRecordId = currentUserId,
    ResourceType = 'T',
    IsActive = true
));

// If Option A fails with a duplicate error on the 2nd record,
// comment out Option A and use Option B at the bottom instead.

resources.add(new ServiceResource(
    Name = 'SR_Vivek_Menon',
    RelatedRecordId = currentUserId,
    ResourceType = 'T',
    IsActive = true
));

resources.add(new ServiceResource(
    Name = 'SR_Kavya_Iyer',
    RelatedRecordId = currentUserId,
    ResourceType = 'T',
    IsActive = true
));

resources.add(new ServiceResource(
    Name = 'SR_Rohan_Deshpande',
    RelatedRecordId = currentUserId,
    ResourceType = 'T',
    IsActive = true
));

resources.add(new ServiceResource(
    Name = 'SR_Priya_Sharma',
    RelatedRecordId = currentUserId,
    ResourceType = 'T',
    IsActive = true
));

resources.add(new ServiceResource(
    Name = 'SR_Meera_Joseph',
    RelatedRecordId = currentUserId,
    ResourceType = 'T',
    IsActive = true
));

resources.add(new ServiceResource(
    Name = 'SR_Arjun_Nair',
    RelatedRecordId = currentUserId,
    ResourceType = 'T',
    IsActive = true
));

resources.add(new ServiceResource(
    Name = 'SR_Deepa_Krishnan',
    RelatedRecordId = currentUserId,
    ResourceType = 'T',
    IsActive = true
));

resources.add(new ServiceResource(
    Name = 'SR_Suresh_Ramachandran',
    RelatedRecordId = currentUserId,
    ResourceType = 'T',
    IsActive = true
));

resources.add(new ServiceResource(
    Name = 'SR_Neha_Patil',
    RelatedRecordId = currentUserId,
    ResourceType = 'T',
    IsActive = true
));

resources.add(new ServiceResource(
    Name = 'SR_Amit_Gupta',
    RelatedRecordId = currentUserId,
    ResourceType = 'T',
    IsActive = true
));

resources.add(new ServiceResource(
    Name = 'SR_Shalini_Kapoor',
    RelatedRecordId = currentUserId,
    ResourceType = 'T',
    IsActive = true
));

insert resources;
System.debug('✅ Step 12 Complete: Inserted ' + resources.size() + ' service resources');
for (ServiceResource sr : resources) {
    System.debug('   → ' + sr.Name + ' (Id: ' + sr.Id + ')');
}

// ---- OPTION B: If duplicate errors occur, use this instead ----
// Uncomment and run ONLY if Option A fails.
// This fetches all available active Users and assigns one per resource.
/*
List<User> availableUsers = [SELECT Id, Name FROM User WHERE IsActive = true AND Profile.Name != null ORDER BY Name LIMIT 12];

if (availableUsers.size() < 12) {
    System.debug('⚠️ Only ' + availableUsers.size() + ' active users available. Creating that many resources.');
}

List<String> doctorNames = new List<String>{
    'SR_Ananya_Rao', 'SR_Vivek_Menon', 'SR_Kavya_Iyer', 'SR_Rohan_Deshpande',
    'SR_Priya_Sharma', 'SR_Meera_Joseph', 'SR_Arjun_Nair', 'SR_Deepa_Krishnan',
    'SR_Suresh_Ramachandran', 'SR_Neha_Patil', 'SR_Amit_Gupta', 'SR_Shalini_Kapoor'
};

List<ServiceResource> resources = new List<ServiceResource>();
for (Integer i = 0; i < Math.min(doctorNames.size(), availableUsers.size()); i++) {
    resources.add(new ServiceResource(
        Name = doctorNames[i],
        RelatedRecordId = availableUsers[i].Id,
        ResourceType = 'T',
        IsActive = true
    ));
}

insert resources;
System.debug('✅ Step 12 Complete: Inserted ' + resources.size() + ' service resources');
for (ServiceResource sr : resources) {
    System.debug('   → ' + sr.Name + ' (Id: ' + sr.Id + ')');
}
*/
