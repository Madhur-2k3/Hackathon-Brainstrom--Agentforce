// ============================================================
// STEP 10a: Create Operating Hours
// Object: OperatingHours
// ============================================================

List<OperatingHours> opHours = new List<OperatingHours>();

// --- Facility Operating Hours ---
opHours.add(new OperatingHours(
    Name = 'Banjara Hills Facility Hours',
    Description = 'Standard operating hours for Onco Global Banjara Hills Cancer Center. Mon-Sat 8AM-8PM.',
    TimeZone = 'Asia/Kolkata'
));

opHours.add(new OperatingHours(
    Name = 'Jubilee Hills Facility Hours',
    Description = 'Operating hours for Jubilee Hills Day Care Center. Mon-Sat 8AM-6PM.',
    TimeZone = 'Asia/Kolkata'
));

opHours.add(new OperatingHours(
    Name = 'HITEC City Facility Hours',
    Description = 'Operating hours for HITEC City Diagnostics Hub. Mon-Sat 7AM-7PM.',
    TimeZone = 'Asia/Kolkata'
));

opHours.add(new OperatingHours(
    Name = 'Indiranagar Facility Hours',
    Description = 'Operating hours for Indiranagar Oncology Institute. Mon-Sat 8AM-8PM.',
    TimeZone = 'Asia/Kolkata'
));

opHours.add(new OperatingHours(
    Name = 'Whitefield Facility Hours',
    Description = 'Operating hours for Whitefield Cancer Center. Mon-Sat 9AM-6PM.',
    TimeZone = 'Asia/Kolkata'
));

opHours.add(new OperatingHours(
    Name = 'Nungambakkam Facility Hours',
    Description = 'Operating hours for Nungambakkam Cancer Center. Mon-Sat 8AM-8PM.',
    TimeZone = 'Asia/Kolkata'
));

opHours.add(new OperatingHours(
    Name = 'Bandra Facility Hours',
    Description = 'Operating hours for Bandra Oncology Center. Mon-Sat 8AM-7PM.',
    TimeZone = 'Asia/Kolkata'
));

opHours.add(new OperatingHours(
    Name = 'Saket Facility Hours',
    Description = 'Operating hours for Saket Cancer Hospital. Mon-Sat 8AM-8PM, Sun 9AM-1PM.',
    TimeZone = 'Asia/Kolkata'
));

// --- Doctor-Specific Clinic Hours ---
opHours.add(new OperatingHours(
    Name = 'Dr. Ananya Rao Clinic Hours',
    Description = 'Mon/Wed/Fri 10AM-2PM, Tue/Thu 2PM-6PM',
    TimeZone = 'Asia/Kolkata'
));

opHours.add(new OperatingHours(
    Name = 'Dr. Vivek Menon Clinic Hours',
    Description = 'Mon/Tue/Thu 9AM-1PM (Banjara Hills), Wed/Fri 9AM-1PM (Jubilee Hills)',
    TimeZone = 'Asia/Kolkata'
));

opHours.add(new OperatingHours(
    Name = 'Dr. Kavya Iyer Clinic Hours',
    Description = 'Mon-Fri 10AM-4PM',
    TimeZone = 'Asia/Kolkata'
));

opHours.add(new OperatingHours(
    Name = 'Dr. Meera Joseph Clinic Hours',
    Description = 'Mon/Wed/Fri 9AM-1PM, Tue/Thu 2PM-6PM',
    TimeZone = 'Asia/Kolkata'
));

opHours.add(new OperatingHours(
    Name = 'Dr. Arjun Nair Clinic Hours',
    Description = 'Mon/Tue/Wed 10AM-2PM (Indiranagar), Thu/Fri 10AM-2PM (Whitefield)',
    TimeZone = 'Asia/Kolkata'
));

opHours.add(new OperatingHours(
    Name = 'Dr. Deepa Krishnan Clinic Hours',
    Description = 'Mon-Fri 9AM-1PM',
    TimeZone = 'Asia/Kolkata'
));

opHours.add(new OperatingHours(
    Name = 'Dr. Neha Patil Clinic Hours',
    Description = 'Mon-Fri 10AM-4PM, Sat 10AM-1PM',
    TimeZone = 'Asia/Kolkata'
));

opHours.add(new OperatingHours(
    Name = 'Dr. Amit Gupta Clinic Hours',
    Description = 'Mon-Fri 9AM-3PM',
    TimeZone = 'Asia/Kolkata'
));

insert opHours;
System.debug('✅ Step 10a Complete: Inserted ' + opHours.size() + ' OperatingHours records');
for (OperatingHours oh : opHours) {
    System.debug('   → ' + oh.Name + ' (Id: ' + oh.Id + ')');
}
