// ============================================================
// STEP 14: Make Visit Types Available in Each Territory
// Object: ServiceTerritoryWorkType
// Prereq: Steps 4, 11
// ============================================================

// Look up work types
Map<String, Id> wtMap = new Map<String, Id>();
for (WorkType wt : [SELECT Id, Name FROM WorkType]) {
    wtMap.put(wt.Name, wt.Id);
}

// Look up territories
Map<String, Id> stMap = new Map<String, Id>();
for (ServiceTerritory st : [SELECT Id, Name FROM ServiceTerritory WHERE Name LIKE 'ST_%']) {
    stMap.put(st.Name, st.Id);
}

System.debug('Work Types: ' + wtMap.size() + ' | Territories: ' + stMap.size());

List<ServiceTerritoryWorkType> mappings = new List<ServiceTerritoryWorkType>();

// --- Banjara Hills (full-service cancer center) → all visit types ---
for (String wtName : new List<String>{
    'New Patient Consultation', 'Follow-Up Review', 'Radiation Planning Session',
    'Chemotherapy Infusion', 'Surgical Consultation', 'Second Opinion Consultation',
    'Bone Marrow Biopsy'
}) {
    mappings.add(new ServiceTerritoryWorkType(
        ServiceTerritoryId = stMap.get('ST_Banjara_Hills'),
        WorkTypeId = wtMap.get(wtName)
    ));
}

// --- Jubilee Hills (day care) → Follow-Up, Chemo, Palliative, Surgical Consult ---
for (String wtName : new List<String>{
    'Follow-Up Review', 'Chemotherapy Infusion', 'Palliative Care Consultation',
    'Surgical Consultation'
}) {
    mappings.add(new ServiceTerritoryWorkType(
        ServiceTerritoryId = stMap.get('ST_Jubilee_Hills'),
        WorkTypeId = wtMap.get(wtName)
    ));
}

// --- HITEC City (diagnostics) → PET-CT Scan ---
mappings.add(new ServiceTerritoryWorkType(
    ServiceTerritoryId = stMap.get('ST_HITEC_City'),
    WorkTypeId = wtMap.get('PET-CT Scan')
));

// --- Indiranagar (full-service) → most visit types ---
for (String wtName : new List<String>{
    'New Patient Consultation', 'Follow-Up Review', 'Chemotherapy Infusion',
    'Surgical Consultation', 'Pediatric Oncology Consultation',
    'Second Opinion Consultation'
}) {
    mappings.add(new ServiceTerritoryWorkType(
        ServiceTerritoryId = stMap.get('ST_Indiranagar'),
        WorkTypeId = wtMap.get(wtName)
    ));
}

// --- Whitefield → Consultation, Follow-Up, Radiation ---
for (String wtName : new List<String>{
    'New Patient Consultation', 'Follow-Up Review', 'Radiation Planning Session'
}) {
    mappings.add(new ServiceTerritoryWorkType(
        ServiceTerritoryId = stMap.get('ST_Whitefield'),
        WorkTypeId = wtMap.get(wtName)
    ));
}

// --- Nungambakkam → Consultation, Follow-Up, Surgical ---
for (String wtName : new List<String>{
    'New Patient Consultation', 'Follow-Up Review', 'Surgical Consultation',
    'Second Opinion Consultation'
}) {
    mappings.add(new ServiceTerritoryWorkType(
        ServiceTerritoryId = stMap.get('ST_Nungambakkam'),
        WorkTypeId = wtMap.get(wtName)
    ));
}

// --- Bandra → Consultation, Follow-Up, Chemo, Second Opinion ---
for (String wtName : new List<String>{
    'New Patient Consultation', 'Follow-Up Review', 'Chemotherapy Infusion',
    'Second Opinion Consultation'
}) {
    mappings.add(new ServiceTerritoryWorkType(
        ServiceTerritoryId = stMap.get('ST_Bandra'),
        WorkTypeId = wtMap.get(wtName)
    ));
}

// --- Saket (largest) → most visit types ---
for (String wtName : new List<String>{
    'New Patient Consultation', 'Follow-Up Review', 'Radiation Planning Session',
    'Surgical Consultation', 'Pediatric Oncology Consultation',
    'Second Opinion Consultation', 'PET-CT Scan'
}) {
    mappings.add(new ServiceTerritoryWorkType(
        ServiceTerritoryId = stMap.get('ST_Saket'),
        WorkTypeId = wtMap.get(wtName)
    ));
}

insert mappings;
System.debug('✅ Step 14 Complete: Inserted ' + mappings.size() + ' territory-worktype mappings');
