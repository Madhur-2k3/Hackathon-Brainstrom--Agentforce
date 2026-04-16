// ============================================================
// STEP 10: Create Operating Hours / Availability Windows
// Object: OperatingHours + TimeSlot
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

// --- Now create TimeSlot records for each OperatingHours ---
// TimeSlot defines the actual day-of-week windows

Map<String, Id> ohMap = new Map<String, Id>();
for (OperatingHours oh : opHours) {
    ohMap.put(oh.Name, oh.Id);
}

List<TimeSlot> timeSlots = new List<TimeSlot>();

// Helper: Create weekday time slots (Mon=1 ... Sun=7)
// Banjara Hills: Mon-Sat 8AM-8PM
for (Integer day = 1; day <= 6; day++) {
    timeSlots.add(new TimeSlot(
        OperatingHoursId = ohMap.get('Banjara Hills Facility Hours'),
        DayOfWeek = getDayName(day),
        StartTime = Time.newInstance(8, 0, 0, 0),
        EndTime = Time.newInstance(20, 0, 0, 0),
        Type = 'Normal'
    ));
}

// Jubilee Hills: Mon-Sat 8AM-6PM
for (Integer day = 1; day <= 6; day++) {
    timeSlots.add(new TimeSlot(
        OperatingHoursId = ohMap.get('Jubilee Hills Facility Hours'),
        DayOfWeek = getDayName(day),
        StartTime = Time.newInstance(8, 0, 0, 0),
        EndTime = Time.newInstance(18, 0, 0, 0),
        Type = 'Normal'
    ));
}

// HITEC City: Mon-Sat 7AM-7PM
for (Integer day = 1; day <= 6; day++) {
    timeSlots.add(new TimeSlot(
        OperatingHoursId = ohMap.get('HITEC City Facility Hours'),
        DayOfWeek = getDayName(day),
        StartTime = Time.newInstance(7, 0, 0, 0),
        EndTime = Time.newInstance(19, 0, 0, 0),
        Type = 'Normal'
    ));
}

// Indiranagar: Mon-Sat 8AM-8PM
for (Integer day = 1; day <= 6; day++) {
    timeSlots.add(new TimeSlot(
        OperatingHoursId = ohMap.get('Indiranagar Facility Hours'),
        DayOfWeek = getDayName(day),
        StartTime = Time.newInstance(8, 0, 0, 0),
        EndTime = Time.newInstance(20, 0, 0, 0),
        Type = 'Normal'
    ));
}

// Whitefield: Mon-Sat 9AM-6PM
for (Integer day = 1; day <= 6; day++) {
    timeSlots.add(new TimeSlot(
        OperatingHoursId = ohMap.get('Whitefield Facility Hours'),
        DayOfWeek = getDayName(day),
        StartTime = Time.newInstance(9, 0, 0, 0),
        EndTime = Time.newInstance(18, 0, 0, 0),
        Type = 'Normal'
    ));
}

// Nungambakkam: Mon-Sat 8AM-8PM
for (Integer day = 1; day <= 6; day++) {
    timeSlots.add(new TimeSlot(
        OperatingHoursId = ohMap.get('Nungambakkam Facility Hours'),
        DayOfWeek = getDayName(day),
        StartTime = Time.newInstance(8, 0, 0, 0),
        EndTime = Time.newInstance(20, 0, 0, 0),
        Type = 'Normal'
    ));
}

// Bandra: Mon-Sat 8AM-7PM
for (Integer day = 1; day <= 6; day++) {
    timeSlots.add(new TimeSlot(
        OperatingHoursId = ohMap.get('Bandra Facility Hours'),
        DayOfWeek = getDayName(day),
        StartTime = Time.newInstance(8, 0, 0, 0),
        EndTime = Time.newInstance(19, 0, 0, 0),
        Type = 'Normal'
    ));
}

// Saket: Mon-Sat 8AM-8PM + Sun 9AM-1PM
for (Integer day = 1; day <= 6; day++) {
    timeSlots.add(new TimeSlot(
        OperatingHoursId = ohMap.get('Saket Facility Hours'),
        DayOfWeek = getDayName(day),
        StartTime = Time.newInstance(8, 0, 0, 0),
        EndTime = Time.newInstance(20, 0, 0, 0),
        Type = 'Normal'
    ));
}
timeSlots.add(new TimeSlot(
    OperatingHoursId = ohMap.get('Saket Facility Hours'),
    DayOfWeek = 'Sunday',
    StartTime = Time.newInstance(9, 0, 0, 0),
    EndTime = Time.newInstance(13, 0, 0, 0),
    Type = 'Normal'
));

// --- Doctor-specific time slots ---

// Dr. Ananya Rao: Mon/Wed/Fri 10AM-2PM, Tue/Thu 2PM-6PM
for (String day : new List<String>{'Monday','Wednesday','Friday'}) {
    timeSlots.add(new TimeSlot(
        OperatingHoursId = ohMap.get('Dr. Ananya Rao Clinic Hours'),
        DayOfWeek = day,
        StartTime = Time.newInstance(10, 0, 0, 0),
        EndTime = Time.newInstance(14, 0, 0, 0),
        Type = 'Normal'
    ));
}
for (String day : new List<String>{'Tuesday','Thursday'}) {
    timeSlots.add(new TimeSlot(
        OperatingHoursId = ohMap.get('Dr. Ananya Rao Clinic Hours'),
        DayOfWeek = day,
        StartTime = Time.newInstance(14, 0, 0, 0),
        EndTime = Time.newInstance(18, 0, 0, 0),
        Type = 'Normal'
    ));
}

// Dr. Vivek Menon: Mon/Tue/Thu 9AM-1PM, Wed/Fri 9AM-1PM
for (String day : new List<String>{'Monday','Tuesday','Thursday'}) {
    timeSlots.add(new TimeSlot(
        OperatingHoursId = ohMap.get('Dr. Vivek Menon Clinic Hours'),
        DayOfWeek = day,
        StartTime = Time.newInstance(9, 0, 0, 0),
        EndTime = Time.newInstance(13, 0, 0, 0),
        Type = 'Normal'
    ));
}
for (String day : new List<String>{'Wednesday','Friday'}) {
    timeSlots.add(new TimeSlot(
        OperatingHoursId = ohMap.get('Dr. Vivek Menon Clinic Hours'),
        DayOfWeek = day,
        StartTime = Time.newInstance(9, 0, 0, 0),
        EndTime = Time.newInstance(13, 0, 0, 0),
        Type = 'Normal'
    ));
}

// Dr. Kavya Iyer: Mon-Fri 10AM-4PM
for (Integer day = 1; day <= 5; day++) {
    timeSlots.add(new TimeSlot(
        OperatingHoursId = ohMap.get('Dr. Kavya Iyer Clinic Hours'),
        DayOfWeek = getDayName(day),
        StartTime = Time.newInstance(10, 0, 0, 0),
        EndTime = Time.newInstance(16, 0, 0, 0),
        Type = 'Normal'
    ));
}

// Dr. Meera Joseph: Mon/Wed/Fri 9AM-1PM, Tue/Thu 2PM-6PM
for (String day : new List<String>{'Monday','Wednesday','Friday'}) {
    timeSlots.add(new TimeSlot(
        OperatingHoursId = ohMap.get('Dr. Meera Joseph Clinic Hours'),
        DayOfWeek = day,
        StartTime = Time.newInstance(9, 0, 0, 0),
        EndTime = Time.newInstance(13, 0, 0, 0),
        Type = 'Normal'
    ));
}
for (String day : new List<String>{'Tuesday','Thursday'}) {
    timeSlots.add(new TimeSlot(
        OperatingHoursId = ohMap.get('Dr. Meera Joseph Clinic Hours'),
        DayOfWeek = day,
        StartTime = Time.newInstance(14, 0, 0, 0),
        EndTime = Time.newInstance(18, 0, 0, 0),
        Type = 'Normal'
    ));
}

// Dr. Arjun Nair: Mon/Tue/Wed 10AM-2PM, Thu/Fri 10AM-2PM
for (Integer day = 1; day <= 5; day++) {
    timeSlots.add(new TimeSlot(
        OperatingHoursId = ohMap.get('Dr. Arjun Nair Clinic Hours'),
        DayOfWeek = getDayName(day),
        StartTime = Time.newInstance(10, 0, 0, 0),
        EndTime = Time.newInstance(14, 0, 0, 0),
        Type = 'Normal'
    ));
}

// Dr. Deepa Krishnan: Mon-Fri 9AM-1PM
for (Integer day = 1; day <= 5; day++) {
    timeSlots.add(new TimeSlot(
        OperatingHoursId = ohMap.get('Dr. Deepa Krishnan Clinic Hours'),
        DayOfWeek = getDayName(day),
        StartTime = Time.newInstance(9, 0, 0, 0),
        EndTime = Time.newInstance(13, 0, 0, 0),
        Type = 'Normal'
    ));
}

// Dr. Neha Patil: Mon-Fri 10AM-4PM, Sat 10AM-1PM
for (Integer day = 1; day <= 5; day++) {
    timeSlots.add(new TimeSlot(
        OperatingHoursId = ohMap.get('Dr. Neha Patil Clinic Hours'),
        DayOfWeek = getDayName(day),
        StartTime = Time.newInstance(10, 0, 0, 0),
        EndTime = Time.newInstance(16, 0, 0, 0),
        Type = 'Normal'
    ));
}
timeSlots.add(new TimeSlot(
    OperatingHoursId = ohMap.get('Dr. Neha Patil Clinic Hours'),
    DayOfWeek = 'Saturday',
    StartTime = Time.newInstance(10, 0, 0, 0),
    EndTime = Time.newInstance(13, 0, 0, 0),
    Type = 'Normal'
));

// Dr. Amit Gupta: Mon-Fri 9AM-3PM
for (Integer day = 1; day <= 5; day++) {
    timeSlots.add(new TimeSlot(
        OperatingHoursId = ohMap.get('Dr. Amit Gupta Clinic Hours'),
        DayOfWeek = getDayName(day),
        StartTime = Time.newInstance(9, 0, 0, 0),
        EndTime = Time.newInstance(15, 0, 0, 0),
        Type = 'Normal'
    ));
}

insert timeSlots;
System.debug('✅ Step 10b Complete: Inserted ' + timeSlots.size() + ' time slots across all operating hours');

// Helper method - must be defined before use in anonymous apex
// Move this to the TOP of the script if you get compilation errors
private static String getDayName(Integer dayNum) {
    Map<Integer, String> dayNames = new Map<Integer, String>{
        1 => 'Monday', 2 => 'Tuesday', 3 => 'Wednesday',
        4 => 'Thursday', 5 => 'Friday', 6 => 'Saturday', 7 => 'Sunday'
    };
    return dayNames.get(dayNum);
}
