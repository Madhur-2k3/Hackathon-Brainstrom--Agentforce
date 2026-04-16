// ============================================================
// STEP 18: Create Appointment Reasons
// Object: AppointmentReason
// Prereq: Step 4 (WorkTypes must exist)
// ============================================================
// NOTE: AppointmentReason field is a UNIQUE picklist.
//       First, delete any partial records from previous attempts.

// Clean up any partial inserts
List<AppointmentReason> existing = [SELECT Id FROM AppointmentReason WHERE Name IN (
    'First Consultation', 'Follow-Up Review', 'Treatment Planning',
    'Post-Treatment Review', 'Second Opinion', 'Symptom Management',
    'Diagnostic Workup', 'Survivorship Care'
)];
if (!existing.isEmpty()) {
    delete existing;
    System.debug('Cleaned up ' + existing.size() + ' partial records');
}

// Look up work types
Map<String, Id> wtMap = new Map<String, Id>();
for (WorkType wt : [SELECT Id, Name FROM WorkType]) {
    wtMap.put(wt.Name, wt.Id);
}
System.debug('Found ' + wtMap.size() + ' work types');

List<AppointmentReason> reasons = new List<AppointmentReason>();

reasons.add(new AppointmentReason(
    Name = 'First Consultation',
    Visibility = 'PATIENT_SELF_SCHEDULING',
    DefaultWorkTypeId = wtMap.get('New Patient Consultation'),
    IsActive = true,
    Description = 'Initial visit to discuss diagnosis, review reports, and plan treatment approach.'
));

reasons.add(new AppointmentReason(
    Name = 'Follow-Up Review',
    Visibility = 'PATIENT_SELF_SCHEDULING',
    DefaultWorkTypeId = wtMap.get('Follow-Up Review'),
    IsActive = true,
    Description = 'Scheduled follow-up to assess treatment progress and review test results.'
));

reasons.add(new AppointmentReason(
    Name = 'Treatment Planning',
    Visibility = 'PATIENT_SELF_SCHEDULING',
    DefaultWorkTypeId = wtMap.get('Radiation Planning Session'),
    IsActive = true,
    Description = 'Dedicated session for detailed treatment planning.'
));

reasons.add(new AppointmentReason(
    Name = 'Post-Treatment Review',
    Visibility = 'PATIENT_SELF_SCHEDULING',
    DefaultWorkTypeId = wtMap.get('Follow-Up Review'),
    IsActive = true,
    Description = 'Evaluation after completion of a treatment cycle or surgery.'
));

reasons.add(new AppointmentReason(
    Name = 'Second Opinion',
    Visibility = 'PATIENT_SELF_SCHEDULING',
    DefaultWorkTypeId = wtMap.get('Second Opinion Consultation'),
    IsActive = true,
    Description = 'Consultation for patients seeking an independent evaluation.'
));

reasons.add(new AppointmentReason(
    Name = 'Symptom Management',
    Visibility = 'PATIENT_SELF_SCHEDULING',
    DefaultWorkTypeId = wtMap.get('Palliative Care Consultation'),
    IsActive = true,
    Description = 'Visit focused on managing treatment-related symptoms and pain.'
));

reasons.add(new AppointmentReason(
    Name = 'Diagnostic Workup',
    Visibility = 'PATIENT_SELF_SCHEDULING',
    DefaultWorkTypeId = wtMap.get('PET-CT Scan'),
    IsActive = true,
    Description = 'Appointment for diagnostic procedures such as biopsies and imaging scans.'
));

reasons.add(new AppointmentReason(
    Name = 'Survivorship Care',
    Visibility = 'PATIENT_SELF_SCHEDULING',
    DefaultWorkTypeId = wtMap.get('Follow-Up Review'),
    IsActive = true,
    Description = 'Long-term follow-up for cancer survivors.'
));

insert reasons;
System.debug('✅ Step 18 Complete: Inserted ' + reasons.size() + ' appointment reasons');
for (AppointmentReason ar : reasons) {
    System.debug('   → ' + ar.Name + ' (Id: ' + ar.Id + ')');
}
