// ============================================================
// STEP 19 & 20: Create Sample Appointments + Assign Doctor Resources
// Objects: ServiceAppointment + AssignedResource
// Prereq: Steps 4, 11, 12, 15
// ============================================================

// --- Build lookup maps ---
Map<String, Id> patientMap = new Map<String, Id>();
for (Account pa : [SELECT Id, FirstName, LastName FROM Account WHERE IsPersonAccount = true AND PersonEmail LIKE '%@email.com']) {
    patientMap.put(pa.FirstName + ' ' + pa.LastName, pa.Id);
}

Map<String, Id> stMap = new Map<String, Id>();
for (ServiceTerritory st : [SELECT Id, Name FROM ServiceTerritory WHERE Name LIKE 'ST_%']) {
    stMap.put(st.Name, st.Id);
}

Map<String, Id> wtMap = new Map<String, Id>();
for (WorkType wt : [SELECT Id, Name FROM WorkType]) {
    wtMap.put(wt.Name, wt.Id);
}

Map<String, Id> srMap = new Map<String, Id>();
for (ServiceResource sr : [SELECT Id, Name FROM ServiceResource WHERE Name LIKE 'SR_%']) {
    srMap.put(sr.Name, sr.Id);
}

System.debug('Patients: ' + patientMap.size() + ' | Territories: ' + stMap.size());
System.debug('WorkTypes: ' + wtMap.size() + ' | Resources: ' + srMap.size());

// ---- STEP 19: Create Service Appointments ----
List<ServiceAppointment> appointments = new List<ServiceAppointment>();

// Appointment 1: Asha Verma → Banjara Hills → Follow-Up (UPCOMING: Confirmed)
appointments.add(new ServiceAppointment(
    ParentRecordId = patientMap.get('Asha Verma'),
    Subject = 'Follow-Up Review - Asha Verma with Dr. Ananya Rao',
    ServiceTerritoryId = stMap.get('ST_Banjara_Hills'),
    WorkTypeId = wtMap.get('Follow-Up Review'),
    SchedStartTime = DateTime.newInstance(2026, 5, 20, 10, 0, 0),
    SchedEndTime = DateTime.newInstance(2026, 5, 20, 10, 30, 0),
    Status = 'Scheduled',
    Description = 'Routine follow-up after 3rd chemotherapy cycle. Review blood work and imaging results. Discuss cycle 4 planning.',
    Street = 'Plot No. 8-2-120, Road No. 12, Banjara Hills',
    City = 'Hyderabad',
    State = 'Telangana',
    PostalCode = '500034',
    Country = 'India'
));

// Appointment 2: Rajesh Kumar → Banjara Hills → Surgical Consultation (UPCOMING: Confirmed)
appointments.add(new ServiceAppointment(
    ParentRecordId = patientMap.get('Rajesh Kumar'),
    Subject = 'Surgical Consultation - Rajesh Kumar with Dr. Vivek Menon',
    ServiceTerritoryId = stMap.get('ST_Banjara_Hills'),
    WorkTypeId = wtMap.get('Surgical Consultation'),
    SchedStartTime = DateTime.newInstance(2026, 5, 22, 9, 0, 0),
    SchedEndTime = DateTime.newInstance(2026, 5, 22, 9, 30, 0),
    Status = 'Scheduled',
    Description = 'Post-operative follow-up consultation. Review pathology results from colon resection. Discuss adjuvant treatment plan.',
    Street = 'Plot No. 8-2-120, Road No. 12, Banjara Hills',
    City = 'Hyderabad',
    State = 'Telangana',
    PostalCode = '500034',
    Country = 'India'
));

// Appointment 3: Sunita Thomas → Indiranagar → New Consultation (UPCOMING: Scheduled)
appointments.add(new ServiceAppointment(
    ParentRecordId = patientMap.get('Sunita Thomas'),
    Subject = 'Gynecologic Oncology Consultation - Sunita Thomas with Dr. Meera Joseph',
    ServiceTerritoryId = stMap.get('ST_Indiranagar'),
    WorkTypeId = wtMap.get('New Patient Consultation'),
    SchedStartTime = DateTime.newInstance(2026, 5, 24, 9, 0, 0),
    SchedEndTime = DateTime.newInstance(2026, 5, 24, 9, 45, 0),
    Status = 'Scheduled',
    Description = 'Initial consultation for newly diagnosed ovarian cancer. Patient should bring all imaging reports, CA-125 results, and biopsy slides.',
    Street = '100 Feet Road, Indiranagar',
    City = 'Bengaluru',
    State = 'Karnataka',
    PostalCode = '560038',
    Country = 'India'
));

// Appointment 4: Lakshmi Reddy → Banjara Hills → Radiation Planning (UPCOMING)
appointments.add(new ServiceAppointment(
    ParentRecordId = patientMap.get('Lakshmi Reddy'),
    Subject = 'Radiation Planning - Lakshmi Reddy with Dr. Kavya Iyer',
    ServiceTerritoryId = stMap.get('ST_Banjara_Hills'),
    WorkTypeId = wtMap.get('Radiation Planning Session'),
    SchedStartTime = DateTime.newInstance(2026, 5, 21, 10, 0, 0),
    SchedEndTime = DateTime.newInstance(2026, 5, 21, 11, 0, 0),
    Status = 'Scheduled',
    Description = 'CT simulation for radiation treatment planning. Patient advised not to apply creams to neck area. Wear loose, button-down shirt.',
    Street = 'Plot No. 8-2-120, Road No. 12, Banjara Hills',
    City = 'Hyderabad',
    State = 'Telangana',
    PostalCode = '500034',
    Country = 'India'
));

// Appointment 5: Mohammed Hussain → Banjara Hills → Bone Marrow Biopsy (UPCOMING)
appointments.add(new ServiceAppointment(
    ParentRecordId = patientMap.get('Mohammed Hussain'),
    Subject = 'Bone Marrow Biopsy - Mohammed Hussain with Dr. Rohan Deshpande',
    ServiceTerritoryId = stMap.get('ST_Banjara_Hills'),
    WorkTypeId = wtMap.get('Bone Marrow Biopsy'),
    SchedStartTime = DateTime.newInstance(2026, 5, 23, 11, 0, 0),
    SchedEndTime = DateTime.newInstance(2026, 5, 23, 11, 45, 0),
    Status = 'Scheduled',
    Description = 'Follow-up bone marrow biopsy to assess treatment response. Patient must stop aspirin/blood thinners 5 days prior. Arrange for someone to drive home.',
    Street = 'Plot No. 8-2-120, Road No. 12, Banjara Hills',
    City = 'Hyderabad',
    State = 'Telangana',
    PostalCode = '500034',
    Country = 'India'
));

// Appointment 6: Karthik Gowda → Whitefield → Follow-Up (UPCOMING)
appointments.add(new ServiceAppointment(
    ParentRecordId = patientMap.get('Karthik Gowda'),
    Subject = 'Follow-Up Review - Karthik Gowda with Dr. Arjun Nair',
    ServiceTerritoryId = stMap.get('ST_Whitefield'),
    WorkTypeId = wtMap.get('Follow-Up Review'),
    SchedStartTime = DateTime.newInstance(2026, 5, 25, 10, 0, 0),
    SchedEndTime = DateTime.newInstance(2026, 5, 25, 10, 20, 0),
    Status = 'Scheduled',
    Description = 'Quarterly follow-up for stomach cancer. Review CT scan results and tumor marker levels.',
    Street = 'ITPL Main Road, Whitefield',
    City = 'Bengaluru',
    State = 'Karnataka',
    PostalCode = '560066',
    Country = 'India'
));

// Appointment 7: Anand Murthy → Indiranagar → Pediatric Consultation (UPCOMING)
appointments.add(new ServiceAppointment(
    ParentRecordId = patientMap.get('Anand Murthy'),
    Subject = 'Pediatric Oncology Review - Anand Murthy with Dr. Deepa Krishnan',
    ServiceTerritoryId = stMap.get('ST_Indiranagar'),
    WorkTypeId = wtMap.get('Pediatric Oncology Consultation'),
    SchedStartTime = DateTime.newInstance(2026, 5, 26, 9, 0, 0),
    SchedEndTime = DateTime.newInstance(2026, 5, 26, 9, 45, 0),
    Status = 'Scheduled',
    Description = 'Monthly review for acute lymphoblastic leukemia maintenance therapy. Guardian (father) must accompany.',
    Street = '100 Feet Road, Indiranagar',
    City = 'Bengaluru',
    State = 'Karnataka',
    PostalCode = '560038',
    Country = 'India'
));

// Appointment 8: Deepak Joshi → Bandra → Chemotherapy (UPCOMING)
appointments.add(new ServiceAppointment(
    ParentRecordId = patientMap.get('Deepak Joshi'),
    Subject = 'Chemotherapy Infusion - Deepak Joshi with Dr. Neha Patil',
    ServiceTerritoryId = stMap.get('ST_Bandra'),
    WorkTypeId = wtMap.get('Chemotherapy Infusion'),
    SchedStartTime = DateTime.newInstance(2026, 5, 19, 10, 0, 0),
    SchedEndTime = DateTime.newInstance(2026, 5, 19, 13, 0, 0),
    Status = 'Scheduled',
    Description = 'Cycle 5 of clinical trial protocol. Pre-medication starts 30 mins before infusion. Light breakfast recommended. Arrange escort.',
    Street = 'Linking Road, Bandra West',
    City = 'Mumbai',
    State = 'Maharashtra',
    PostalCode = '400050',
    Country = 'India'
));

// Appointment 9: Neeraj Saxena → Saket → Follow-Up (UPCOMING)
appointments.add(new ServiceAppointment(
    ParentRecordId = patientMap.get('Neeraj Saxena'),
    Subject = 'Radiation Follow-Up - Neeraj Saxena with Dr. Amit Gupta',
    ServiceTerritoryId = stMap.get('ST_Saket'),
    WorkTypeId = wtMap.get('Follow-Up Review'),
    SchedStartTime = DateTime.newInstance(2026, 5, 27, 9, 0, 0),
    SchedEndTime = DateTime.newInstance(2026, 5, 27, 9, 20, 0),
    Status = 'Scheduled',
    Description = 'Post-CyberKnife follow-up. Review latest PET-CT scan. Assess treatment response for lung lesion.',
    Street = 'Saket District Centre, Press Enclave Marg',
    City = 'New Delhi',
    State = 'Delhi',
    PostalCode = '110017',
    Country = 'India'
));

// Appointment 10: Priya Rajan → Nungambakkam → Second Opinion (UPCOMING)
appointments.add(new ServiceAppointment(
    ParentRecordId = patientMap.get('Priya Rajan'),
    Subject = 'Second Opinion - Priya Rajan with Dr. Suresh Ramachandran',
    ServiceTerritoryId = stMap.get('ST_Nungambakkam'),
    WorkTypeId = wtMap.get('Second Opinion Consultation'),
    SchedStartTime = DateTime.newInstance(2026, 5, 28, 11, 0, 0),
    SchedEndTime = DateTime.newInstance(2026, 5, 28, 12, 0, 0),
    Status = 'Scheduled',
    Description = 'Second opinion consultation for post-surgical management of head and neck cancer. Patient should bring complete surgical notes and pathology report.',
    Street = 'Anna Salai, Nungambakkam',
    City = 'Chennai',
    State = 'Tamil Nadu',
    PostalCode = '600034',
    Country = 'India'
));

// --- PAST Appointments (for history/audit trail demo) ---

// Past Appointment 1: Asha Verma → Banjara Hills (COMPLETED)
appointments.add(new ServiceAppointment(
    ParentRecordId = patientMap.get('Asha Verma'),
    Subject = 'New Patient Consultation - Asha Verma with Dr. Ananya Rao',
    ServiceTerritoryId = stMap.get('ST_Banjara_Hills'),
    WorkTypeId = wtMap.get('New Patient Consultation'),
    SchedStartTime = DateTime.newInstance(2026, 3, 15, 10, 0, 0),
    SchedEndTime = DateTime.newInstance(2026, 3, 15, 10, 45, 0),
    Status = 'Completed',
    Description = 'Initial consultation completed. Diagnosed with Stage II invasive ductal carcinoma. Treatment plan: neoadjuvant chemotherapy followed by surgery.',
    Street = 'Plot No. 8-2-120, Road No. 12, Banjara Hills',
    City = 'Hyderabad',
    State = 'Telangana',
    PostalCode = '500034',
    Country = 'India'
));

// Past Appointment 2: Rajesh Kumar → Banjara Hills (COMPLETED)
appointments.add(new ServiceAppointment(
    ParentRecordId = patientMap.get('Rajesh Kumar'),
    Subject = 'Past Surgical Consultation - Rajesh Kumar with Dr. Vivek Menon',
    ServiceTerritoryId = stMap.get('ST_Banjara_Hills'),
    WorkTypeId = wtMap.get('Surgical Consultation'),
    SchedStartTime = DateTime.newInstance(2026, 4, 1, 9, 0, 0),
    SchedEndTime = DateTime.newInstance(2026, 4, 1, 9, 30, 0),
    Status = 'Completed',
    Description = 'Pre-surgical evaluation completed. Patient cleared for laparoscopic right hemicolectomy scheduled for April 10.',
    Street = 'Plot No. 8-2-120, Road No. 12, Banjara Hills',
    City = 'Hyderabad',
    State = 'Telangana',
    PostalCode = '500034',
    Country = 'India'
));

// Past Appointment 3: Cancelled appointment (for demo)
appointments.add(new ServiceAppointment(
    ParentRecordId = patientMap.get('Karthik Gowda'),
    Subject = 'Follow-Up Review - Karthik Gowda (CANCELLED)',
    ServiceTerritoryId = stMap.get('ST_Indiranagar'),
    WorkTypeId = wtMap.get('Follow-Up Review'),
    SchedStartTime = DateTime.newInstance(2026, 4, 10, 10, 0, 0),
    SchedEndTime = DateTime.newInstance(2026, 4, 10, 10, 20, 0),
    Status = 'Canceled',
    Description = 'Cancelled by patient due to scheduling conflict. Rescheduled to Whitefield center on May 25.',
    Street = '100 Feet Road, Indiranagar',
    City = 'Bengaluru',
    State = 'Karnataka',
    PostalCode = '560038',
    Country = 'India'
));

insert appointments;
System.debug('✅ Step 19 Complete: Inserted ' + appointments.size() + ' service appointments');

// ---- STEP 20: Assign doctor resources to appointments ----
// Build a map of appointment subject → appointment Id
Map<String, Id> apptMap = new Map<String, Id>();
for (ServiceAppointment sa : appointments) {
    apptMap.put(sa.Subject, sa.Id);
}

List<AssignedResource> assignedResources = new List<AssignedResource>();

// Appointment 1: Asha Verma → Dr. Ananya Rao
assignedResources.add(new AssignedResource(
    ServiceAppointmentId = apptMap.get('Follow-Up Review - Asha Verma with Dr. Ananya Rao'),
    ServiceResourceId = srMap.get('SR_Ananya_Rao')
));

// Appointment 2: Rajesh Kumar → Dr. Vivek Menon
assignedResources.add(new AssignedResource(
    ServiceAppointmentId = apptMap.get('Surgical Consultation - Rajesh Kumar with Dr. Vivek Menon'),
    ServiceResourceId = srMap.get('SR_Vivek_Menon')
));

// Appointment 3: Sunita Thomas → Dr. Meera Joseph
assignedResources.add(new AssignedResource(
    ServiceAppointmentId = apptMap.get('Gynecologic Oncology Consultation - Sunita Thomas with Dr. Meera Joseph'),
    ServiceResourceId = srMap.get('SR_Meera_Joseph')
));

// Appointment 4: Lakshmi Reddy → Dr. Kavya Iyer
assignedResources.add(new AssignedResource(
    ServiceAppointmentId = apptMap.get('Radiation Planning - Lakshmi Reddy with Dr. Kavya Iyer'),
    ServiceResourceId = srMap.get('SR_Kavya_Iyer')
));

// Appointment 5: Mohammed Hussain → Dr. Rohan Deshpande
assignedResources.add(new AssignedResource(
    ServiceAppointmentId = apptMap.get('Bone Marrow Biopsy - Mohammed Hussain with Dr. Rohan Deshpande'),
    ServiceResourceId = srMap.get('SR_Rohan_Deshpande')
));

// Appointment 6: Karthik Gowda → Dr. Arjun Nair
assignedResources.add(new AssignedResource(
    ServiceAppointmentId = apptMap.get('Follow-Up Review - Karthik Gowda with Dr. Arjun Nair'),
    ServiceResourceId = srMap.get('SR_Arjun_Nair')
));

// Appointment 7: Anand Murthy → Dr. Deepa Krishnan
assignedResources.add(new AssignedResource(
    ServiceAppointmentId = apptMap.get('Pediatric Oncology Review - Anand Murthy with Dr. Deepa Krishnan'),
    ServiceResourceId = srMap.get('SR_Deepa_Krishnan')
));

// Appointment 8: Deepak Joshi → Dr. Neha Patil
assignedResources.add(new AssignedResource(
    ServiceAppointmentId = apptMap.get('Chemotherapy Infusion - Deepak Joshi with Dr. Neha Patil'),
    ServiceResourceId = srMap.get('SR_Neha_Patil')
));

// Appointment 9: Neeraj Saxena → Dr. Amit Gupta
assignedResources.add(new AssignedResource(
    ServiceAppointmentId = apptMap.get('Radiation Follow-Up - Neeraj Saxena with Dr. Amit Gupta'),
    ServiceResourceId = srMap.get('SR_Amit_Gupta')
));

// Appointment 10: Priya Rajan → Dr. Suresh Ramachandran
assignedResources.add(new AssignedResource(
    ServiceAppointmentId = apptMap.get('Second Opinion - Priya Rajan with Dr. Suresh Ramachandran'),
    ServiceResourceId = srMap.get('SR_Suresh_Ramachandran')
));

// Past appointments
assignedResources.add(new AssignedResource(
    ServiceAppointmentId = apptMap.get('New Patient Consultation - Asha Verma with Dr. Ananya Rao'),
    ServiceResourceId = srMap.get('SR_Ananya_Rao')
));

assignedResources.add(new AssignedResource(
    ServiceAppointmentId = apptMap.get('Past Surgical Consultation - Rajesh Kumar with Dr. Vivek Menon'),
    ServiceResourceId = srMap.get('SR_Vivek_Menon')
));

insert assignedResources;
System.debug('✅ Step 20 Complete: Inserted ' + assignedResources.size() + ' assigned resource records');
System.debug('');
System.debug('🎉 ALL DATA LOADING COMPLETE! 🎉');
System.debug('Summary:');
System.debug('  → ' + appointments.size() + ' appointments created (10 upcoming + 3 historical)');
System.debug('  → ' + assignedResources.size() + ' doctor assignments made');
