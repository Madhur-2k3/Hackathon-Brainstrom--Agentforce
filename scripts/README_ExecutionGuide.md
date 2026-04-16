# Onco Global — Data Loading Scripts

## Execution Guide

Run each script **in order** via **Developer Console → Debug → Open Execute Anonymous Window**.  
Copy-paste the entire script content, then click **Execute**.

### Execution Order

| Step | Script File | Records Created | Depends On |
|------|------------|----------------|------------|
| 1 | `Step01_CreateHospitalOrganizations.apex` | 5 Business Accounts | — |
| 2 | `Step02_CreateHealthcareFacilities.apex` | 8 HealthcareFacility | Step 1 |
| 3 | `Step03_CreateCareSpecialties.apex` | 9 CareSpecialty | — |
| 4 | `Step04_CreateWorkTypes.apex` | 10 WorkType | — |
| 5 | `Step05_MapWorkTypesToSpecialties.apex` | 19 WorkTypeCareSpecialty | Steps 3, 4 |
| 6 | `Step06_CreateDoctorContacts.apex` | 12 Contact (doctors) | Step 1 |
| 7 | `Step07_CreateHealthcareProviders.apex` | 12 HealthcareProvider | Step 6 |
| 8 | `Step08_LinkDoctorsToFacilities.apex` | 14 HealthcarePractitionerFacility | Steps 2, 7 |
| 9 | `Step09_LinkDoctorFacilityToSpecialty.apex` | 14 CareProviderFacilitySpecialty | Steps 3, 8 |
| 10 | `Step10_CreateOperatingHours.apex` | 16 OperatingHours + ~100 TimeSlot | — |
| 11 | `Step11_CreateServiceTerritories.apex` | 8 ServiceTerritory | Step 10 |
| 12 | `Step12_CreateServiceResources.apex` | 12 ServiceResource | Steps 6, 10 |
| 13 | `Step13_AssignResourcesToTerritories.apex` | 14 ServiceTerritoryMember | Steps 11, 12 |
| 14 | `Step14_MapWorkTypesToTerritories.apex` | ~35 ServiceTerritoryWorkType | Steps 4, 11 |
| 15 | `Step15_CreatePatientAccounts.apex` | 10 Person Accounts | — |
| 16-17 | `Step16_17_CreateCaregiversAndLink.apex` | 5 Contacts + 4 ACR | Step 15 |
| 18 | `Step18_CreateAppointmentReasons.apex` | 8 AppointmentReason | — |
| 19-20 | `Step19_20_CreateAppointmentsAndAssign.apex` | 13 Appointments + 12 AssignedResource | Steps 4, 11, 12, 15 |

### Total Records: ~300+

## ⚠️ Important Notes

### Before Running

1. **Enable Person Accounts** if not already enabled (Setup → Account Settings)
2. **Enable Health Cloud** features (Provider Data Model, Intelligent Appointment Management)
3. **Enable Field Service / Scheduler** for ServiceAppointment, ServiceResource, ServiceTerritory objects
4. **Check object accessibility** — ensure your profile has CRUD access to all objects above

### Potential Issues & Fixes

| Issue | Fix |
|-------|-----|
| `Description__c` not found on CareSpecialty | Remove that line from Step 3 — it's a custom field suggestion |
| `PractitionerId` not found on HealthcareProvider | Check your org's field API name — could be `PractitionerContactId` or need page layout config |
| Person Account record type not found | Check available RT names by uncommenting the debug loop in Step 15 |
| `Status` picklist values don't match | Check Setup → Object Manager → [Object] → Fields for valid picklist values |
| `Roles` field on AccountContactRelation | May need to add 'Caregiver' to the Roles picklist values first |
| TimeSlot `Type` field | Changed to 'Normal' — verify valid values in your org |

### After Running

Check your data by visiting:
- **Accounts** tab → filter by "Onco Global" for hospitals  
- **Healthcare Facilities** tab  
- **Service Appointments** tab → list view showing upcoming appointments  
- **Service Resources** tab  

### Cleanup Script (if needed)

```apex
// WARNING: This deletes ALL data created by these scripts
// Run only if you need to start over

delete [SELECT Id FROM AssignedResource WHERE ServiceResource.Name LIKE 'SR_%'];
delete [SELECT Id FROM ServiceAppointment WHERE Subject LIKE '%Onco Global%' OR Subject LIKE '%Dr.%'];
delete [SELECT Id FROM ServiceTerritoryMember WHERE ServiceTerritory.Name LIKE 'ST_%'];
delete [SELECT Id FROM ServiceTerritoryWorkType WHERE ServiceTerritory.Name LIKE 'ST_%'];
delete [SELECT Id FROM ServiceTerritory WHERE Name LIKE 'ST_%'];
delete [SELECT Id FROM ServiceResource WHERE Name LIKE 'SR_%'];
delete [SELECT Id FROM TimeSlot WHERE OperatingHours.TimeZone = 'Asia/Kolkata'];
delete [SELECT Id FROM OperatingHours WHERE TimeZone = 'Asia/Kolkata'];
delete [SELECT Id FROM CareProviderFacilitySpecialty WHERE Name LIKE 'Dr.%'];
delete [SELECT Id FROM HealthcarePractitionerFacility WHERE Name LIKE 'Dr.%'];
delete [SELECT Id FROM HealthcareProvider WHERE Name LIKE 'Dr.%'];
delete [SELECT Id FROM WorkTypeCareSpecialty];
delete [SELECT Id FROM CareSpecialty WHERE IsActive = true];
delete [SELECT Id FROM WorkType];
delete [SELECT Id FROM AppointmentReason];
delete [SELECT Id FROM AccountContactRelation WHERE Roles = 'Caregiver'];
delete [SELECT Id FROM Contact WHERE Email LIKE '%@oncoglobal.in' OR Email LIKE '%cg@email.com'];
delete [SELECT Id FROM HealthcareFacility WHERE Name LIKE 'Onco Global%'];
delete [SELECT Id FROM Account WHERE IsPersonAccount = true AND PersonEmail LIKE '%@email.com'];
delete [SELECT Id FROM Account WHERE Name LIKE 'Onco Global%'];
```


