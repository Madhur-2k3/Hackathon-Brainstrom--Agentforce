// ============================================================
// STEP 19: Create Sample Service Appointments
// Object: ServiceAppointment
// Prereq: Steps 4, 11, 15
// ============================================================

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

System.debug('Patients: ' + patientMap.size() + ' | Territories: ' + stMap.size() + ' | WorkTypes: ' + wtMap.size());

List<ServiceAppointment> appointments = new List<ServiceAppointment>();

// Appt 1: Asha Verma → Follow-Up (UPCOMING)
appointments.add(new ServiceAppointment(
    ParentRecordId = patientMap.get('Asha Verma'),
    Subject = 'Follow-Up Review - Asha Verma with Dr. Ananya Rao',
    ServiceTerritoryId = stMap.get('ST_Banjara_Hills'),
    WorkTypeId = wtMap.get('Follow-Up Review'),
    SchedStartTime = DateTime.newInstance(2026, 5, 20, 10, 0, 0),
    SchedEndTime = DateTime.newInstance(2026, 5, 20, 10, 30, 0),
    Status = 'Scheduled'
));

// Appt 2: Rajesh Kumar → Surgical Consultation (UPCOMING)
appointments.add(new ServiceAppointment(
    ParentRecordId = patientMap.get('Rajesh Kumar'),
    Subject = 'Surgical Consultation - Rajesh Kumar with Dr. Vivek Menon',
    ServiceTerritoryId = stMap.get('ST_Banjara_Hills'),
    WorkTypeId = wtMap.get('Surgical Consultation'),
    SchedStartTime = DateTime.newInstance(2026, 5, 22, 9, 0, 0),
    SchedEndTime = DateTime.newInstance(2026, 5, 22, 9, 30, 0),
    Status = 'Scheduled'
));

// Appt 3: Sunita Thomas → New Consultation (UPCOMING)
appointments.add(new ServiceAppointment(
    ParentRecordId = patientMap.get('Sunita Thomas'),
    Subject = 'Gynecologic Oncology - Sunita Thomas with Dr. Meera Joseph',
    ServiceTerritoryId = stMap.get('ST_Indiranagar'),
    WorkTypeId = wtMap.get('New Patient Consultation'),
    SchedStartTime = DateTime.newInstance(2026, 5, 24, 9, 0, 0),
    SchedEndTime = DateTime.newInstance(2026, 5, 24, 9, 45, 0),
    Status = 'Scheduled'
));

// Appt 4: Lakshmi Reddy → Radiation Planning (UPCOMING)
appointments.add(new ServiceAppointment(
    ParentRecordId = patientMap.get('Lakshmi Reddy'),
    Subject = 'Radiation Planning - Lakshmi Reddy with Dr. Kavya Iyer',
    ServiceTerritoryId = stMap.get('ST_Banjara_Hills'),
    WorkTypeId = wtMap.get('Radiation Planning Session'),
    SchedStartTime = DateTime.newInstance(2026, 5, 21, 10, 0, 0),
    SchedEndTime = DateTime.newInstance(2026, 5, 21, 11, 0, 0),
    Status = 'Scheduled'
));

// Appt 5: Mohammed Hussain → Bone Marrow Biopsy (UPCOMING)
appointments.add(new ServiceAppointment(
    ParentRecordId = patientMap.get('Mohammed Hussain'),
    Subject = 'Bone Marrow Biopsy - Mohammed Hussain with Dr. Rohan Deshpande',
    ServiceTerritoryId = stMap.get('ST_Banjara_Hills'),
    WorkTypeId = wtMap.get('Bone Marrow Biopsy'),
    SchedStartTime = DateTime.newInstance(2026, 5, 23, 11, 0, 0),
    SchedEndTime = DateTime.newInstance(2026, 5, 23, 11, 45, 0),
    Status = 'Scheduled'
));

// Appt 6: Karthik Gowda → Follow-Up (UPCOMING)
appointments.add(new ServiceAppointment(
    ParentRecordId = patientMap.get('Karthik Gowda'),
    Subject = 'Follow-Up Review - Karthik Gowda with Dr. Arjun Nair',
    ServiceTerritoryId = stMap.get('ST_Whitefield'),
    WorkTypeId = wtMap.get('Follow-Up Review'),
    SchedStartTime = DateTime.newInstance(2026, 5, 25, 10, 0, 0),
    SchedEndTime = DateTime.newInstance(2026, 5, 25, 10, 20, 0),
    Status = 'Scheduled'
));

// Appt 7: Anand Murthy → Pediatric Consultation (UPCOMING)
appointments.add(new ServiceAppointment(
    ParentRecordId = patientMap.get('Anand Murthy'),
    Subject = 'Pediatric Oncology - Anand Murthy with Dr. Deepa Krishnan',
    ServiceTerritoryId = stMap.get('ST_Indiranagar'),
    WorkTypeId = wtMap.get('Pediatric Oncology Consultation'),
    SchedStartTime = DateTime.newInstance(2026, 5, 26, 9, 0, 0),
    SchedEndTime = DateTime.newInstance(2026, 5, 26, 9, 45, 0),
    Status = 'Scheduled'
));

// Appt 8: Deepak Joshi → Chemotherapy (UPCOMING)
appointments.add(new ServiceAppointment(
    ParentRecordId = patientMap.get('Deepak Joshi'),
    Subject = 'Chemotherapy Infusion - Deepak Joshi with Dr. Neha Patil',
    ServiceTerritoryId = stMap.get('ST_Bandra'),
    WorkTypeId = wtMap.get('Chemotherapy Infusion'),
    SchedStartTime = DateTime.newInstance(2026, 5, 19, 10, 0, 0),
    SchedEndTime = DateTime.newInstance(2026, 5, 19, 13, 0, 0),
    Status = 'Scheduled'
));

// Appt 9: Neeraj Saxena → Follow-Up (UPCOMING)
appointments.add(new ServiceAppointment(
    ParentRecordId = patientMap.get('Neeraj Saxena'),
    Subject = 'Radiation Follow-Up - Neeraj Saxena with Dr. Amit Gupta',
    ServiceTerritoryId = stMap.get('ST_Saket'),
    WorkTypeId = wtMap.get('Follow-Up Review'),
    SchedStartTime = DateTime.newInstance(2026, 5, 27, 9, 0, 0),
    SchedEndTime = DateTime.newInstance(2026, 5, 27, 9, 20, 0),
    Status = 'Scheduled'
));

// Appt 10: Priya Rajan → Second Opinion (UPCOMING)
appointments.add(new ServiceAppointment(
    ParentRecordId = patientMap.get('Priya Rajan'),
    Subject = 'Second Opinion - Priya Rajan with Dr. Suresh Ramachandran',
    ServiceTerritoryId = stMap.get('ST_Nungambakkam'),
    WorkTypeId = wtMap.get('Second Opinion Consultation'),
    SchedStartTime = DateTime.newInstance(2026, 5, 28, 11, 0, 0),
    SchedEndTime = DateTime.newInstance(2026, 5, 28, 12, 0, 0),
    Status = 'Scheduled'
));

// Past Appt 1: Asha Verma (COMPLETED)
appointments.add(new ServiceAppointment(
    ParentRecordId = patientMap.get('Asha Verma'),
    Subject = 'New Patient Consultation - Asha Verma with Dr. Ananya Rao',
    ServiceTerritoryId = stMap.get('ST_Banjara_Hills'),
    WorkTypeId = wtMap.get('New Patient Consultation'),
    SchedStartTime = DateTime.newInstance(2026, 3, 15, 10, 0, 0),
    SchedEndTime = DateTime.newInstance(2026, 3, 15, 10, 45, 0),
    Status = 'Completed'
));

// Past Appt 2: Rajesh Kumar (COMPLETED)
appointments.add(new ServiceAppointment(
    ParentRecordId = patientMap.get('Rajesh Kumar'),
    Subject = 'Past Surgical Consultation - Rajesh Kumar with Dr. Vivek Menon',
    ServiceTerritoryId = stMap.get('ST_Banjara_Hills'),
    WorkTypeId = wtMap.get('Surgical Consultation'),
    SchedStartTime = DateTime.newInstance(2026, 4, 1, 9, 0, 0),
    SchedEndTime = DateTime.newInstance(2026, 4, 1, 9, 30, 0),
    Status = 'Completed'
));

// Past Appt 3: Karthik Gowda (CANCELLED)
appointments.add(new ServiceAppointment(
    ParentRecordId = patientMap.get('Karthik Gowda'),
    Subject = 'Follow-Up Review - Karthik Gowda (CANCELLED)',
    ServiceTerritoryId = stMap.get('ST_Indiranagar'),
    WorkTypeId = wtMap.get('Follow-Up Review'),
    SchedStartTime = DateTime.newInstance(2026, 4, 10, 10, 0, 0),
    SchedEndTime = DateTime.newInstance(2026, 4, 10, 10, 20, 0),
    Status = 'Canceled'
));

insert appointments;
System.debug('✅ Step 19 Complete: Inserted ' + appointments.size() + ' appointments');
for (ServiceAppointment sa : appointments) {
    System.debug('   → ' + sa.Subject + ' (Id: ' + sa.Id + ')');
}
