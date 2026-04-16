// ============================================================
// STEP 20: Assign Doctor Resources to Appointments
// Object: AssignedResource
// Prereq: Steps 12, 19
// ============================================================

Map<String, Id> srMap = new Map<String, Id>();
for (ServiceResource sr : [SELECT Id, Name FROM ServiceResource WHERE Name LIKE 'SR_%']) {
    srMap.put(sr.Name, sr.Id);
}

Map<String, Id> apptMap = new Map<String, Id>();
for (ServiceAppointment sa : [SELECT Id, Subject FROM ServiceAppointment WHERE Subject LIKE '%Dr.%' ORDER BY CreatedDate DESC LIMIT 20]) {
    apptMap.put(sa.Subject, sa.Id);
}

System.debug('Resources: ' + srMap.size() + ' | Appointments: ' + apptMap.size());

List<AssignedResource> assigned = new List<AssignedResource>();

assigned.add(new AssignedResource(
    ServiceAppointmentId = apptMap.get('Follow-Up Review - Asha Verma with Dr. Ananya Rao'),
    ServiceResourceId = srMap.get('SR_Ananya_Rao')
));

assigned.add(new AssignedResource(
    ServiceAppointmentId = apptMap.get('Surgical Consultation - Rajesh Kumar with Dr. Vivek Menon'),
    ServiceResourceId = srMap.get('SR_Vivek_Menon')
));

assigned.add(new AssignedResource(
    ServiceAppointmentId = apptMap.get('Gynecologic Oncology - Sunita Thomas with Dr. Meera Joseph'),
    ServiceResourceId = srMap.get('SR_Meera_Joseph')
));

assigned.add(new AssignedResource(
    ServiceAppointmentId = apptMap.get('Radiation Planning - Lakshmi Reddy with Dr. Kavya Iyer'),
    ServiceResourceId = srMap.get('SR_Kavya_Iyer')
));

assigned.add(new AssignedResource(
    ServiceAppointmentId = apptMap.get('Bone Marrow Biopsy - Mohammed Hussain with Dr. Rohan Deshpande'),
    ServiceResourceId = srMap.get('SR_Rohan_Deshpande')
));

assigned.add(new AssignedResource(
    ServiceAppointmentId = apptMap.get('Follow-Up Review - Karthik Gowda with Dr. Arjun Nair'),
    ServiceResourceId = srMap.get('SR_Arjun_Nair')
));

assigned.add(new AssignedResource(
    ServiceAppointmentId = apptMap.get('Pediatric Oncology - Anand Murthy with Dr. Deepa Krishnan'),
    ServiceResourceId = srMap.get('SR_Deepa_Krishnan')
));

assigned.add(new AssignedResource(
    ServiceAppointmentId = apptMap.get('Chemotherapy Infusion - Deepak Joshi with Dr. Neha Patil'),
    ServiceResourceId = srMap.get('SR_Neha_Patil')
));

assigned.add(new AssignedResource(
    ServiceAppointmentId = apptMap.get('Radiation Follow-Up - Neeraj Saxena with Dr. Amit Gupta'),
    ServiceResourceId = srMap.get('SR_Amit_Gupta')
));

assigned.add(new AssignedResource(
    ServiceAppointmentId = apptMap.get('Second Opinion - Priya Rajan with Dr. Suresh Ramachandran'),
    ServiceResourceId = srMap.get('SR_Suresh_Ramachandran')
));

// Past appointments
assigned.add(new AssignedResource(
    ServiceAppointmentId = apptMap.get('New Patient Consultation - Asha Verma with Dr. Ananya Rao'),
    ServiceResourceId = srMap.get('SR_Ananya_Rao')
));

assigned.add(new AssignedResource(
    ServiceAppointmentId = apptMap.get('Past Surgical Consultation - Rajesh Kumar with Dr. Vivek Menon'),
    ServiceResourceId = srMap.get('SR_Vivek_Menon')
));

insert assigned;
System.debug('✅ Step 20 Complete: Inserted ' + assigned.size() + ' assigned resources');
System.debug('🎉 ALL DATA LOADING COMPLETE! 🎉');
