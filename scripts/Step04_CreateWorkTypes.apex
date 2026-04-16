// ============================================================
// STEP 4: Create Visit / Appointment Types
// Object: WorkType
// ============================================================

List<WorkType> workTypes = new List<WorkType>();

workTypes.add(new WorkType(
    Name = 'New Patient Consultation',
    EstimatedDuration = 45,
    DurationType = 'Minutes',
    BlockTimeBeforeAppointment = 0,
    BlockTimeAfterAppointment = 15,
    Description = 'Initial consultation for new patients. Includes medical history review, physical examination, diagnostic evaluation, and treatment planning discussion. Patients should bring all previous medical records and imaging reports.'
));

workTypes.add(new WorkType(
    Name = 'Follow-Up Review',
    EstimatedDuration = 20,
    DurationType = 'Minutes',
    BlockTimeBeforeAppointment = 0,
    BlockTimeAfterAppointment = 10,
    Description = 'Routine follow-up visit for patients under active treatment or surveillance. Includes progress assessment, lab review, and treatment plan adjustments.'
));

workTypes.add(new WorkType(
    Name = 'Radiation Planning Session',
    EstimatedDuration = 60,
    DurationType = 'Minutes',
    BlockTimeBeforeAppointment = 15,
    BlockTimeAfterAppointment = 15,
    Description = 'CT simulation and radiation treatment planning session. Patient should wear comfortable clothing and avoid applying lotions or creams to the treatment area.'
));

workTypes.add(new WorkType(
    Name = 'Chemotherapy Infusion',
    EstimatedDuration = 180,
    DurationType = 'Minutes',
    BlockTimeBeforeAppointment = 30,
    BlockTimeAfterAppointment = 30,
    Description = 'Chemotherapy infusion session in the day care unit. Pre-medication and hydration included. Patient should eat a light meal before arrival and arrange for escort after treatment.'
));

workTypes.add(new WorkType(
    Name = 'Surgical Consultation',
    EstimatedDuration = 30,
    DurationType = 'Minutes',
    BlockTimeBeforeAppointment = 0,
    BlockTimeAfterAppointment = 10,
    Description = 'Pre-surgical evaluation and counseling. Discussion of surgical options, risks, and expected outcomes. Patient should bring recent imaging and biopsy reports.'
));

workTypes.add(new WorkType(
    Name = 'Pediatric Oncology Consultation',
    EstimatedDuration = 45,
    DurationType = 'Minutes',
    BlockTimeBeforeAppointment = 10,
    BlockTimeAfterAppointment = 15,
    Description = 'Consultation for child and adolescent cancer patients. A child-friendly environment is provided. Guardian must accompany the patient.'
));

workTypes.add(new WorkType(
    Name = 'Palliative Care Consultation',
    EstimatedDuration = 40,
    DurationType = 'Minutes',
    BlockTimeBeforeAppointment = 0,
    BlockTimeAfterAppointment = 10,
    Description = 'Supportive care assessment focusing on symptom management, pain control, and quality of life. Includes psychosocial evaluation and caregiver support planning.'
));

workTypes.add(new WorkType(
    Name = 'Second Opinion Consultation',
    EstimatedDuration = 60,
    DurationType = 'Minutes',
    BlockTimeBeforeAppointment = 0,
    BlockTimeAfterAppointment = 15,
    Description = 'Comprehensive second opinion review. Patient should bring complete treatment history, pathology slides, and all imaging studies for thorough evaluation.'
));

workTypes.add(new WorkType(
    Name = 'PET-CT Scan',
    EstimatedDuration = 120,
    DurationType = 'Minutes',
    BlockTimeBeforeAppointment = 60,
    BlockTimeAfterAppointment = 15,
    Description = 'PET-CT imaging for cancer staging and treatment response evaluation. Patient must fast for 6 hours before the scan. Wear comfortable clothing without metal.'
));

workTypes.add(new WorkType(
    Name = 'Bone Marrow Biopsy',
    EstimatedDuration = 45,
    DurationType = 'Minutes',
    BlockTimeBeforeAppointment = 15,
    BlockTimeAfterAppointment = 30,
    Description = 'Bone marrow aspiration and biopsy procedure for diagnosis and monitoring of blood cancers. Should not take blood-thinning medications 5 days prior.'
));

insert workTypes;
System.debug('✅ Step 4 Complete: Inserted ' + workTypes.size() + ' work types');
for (WorkType wt : workTypes) {
    System.debug('   → ' + wt.Name + ' | Duration: ' + wt.EstimatedDuration + ' min (Id: ' + wt.Id + ')');
}
