// ============================================================
// STEP 10b: Create Time Slots for Operating Hours
// Object: TimeSlot
// Prereq: Step 10a (OperatingHours must exist)
// ============================================================

// Day name map (replaces the helper method that doesn't work in anonymous Apex)
Map<Integer, String> dayNames = new Map<Integer, String>{
    1 => 'Monday', 2 => 'Tuesday', 3 => 'Wednesday',
    4 => 'Thursday', 5 => 'Friday', 6 => 'Saturday', 7 => 'Sunday'
};

// Look up all operating hours
Map<String, Id> ohMap = new Map<String, Id>();
for (OperatingHours oh : [SELECT Id, Name FROM OperatingHours WHERE TimeZone = 'Asia/Kolkata']) {
    ohMap.put(oh.Name, oh.Id);
}
System.debug('Found ' + ohMap.size() + ' OperatingHours records');

List<TimeSlot> timeSlots = new List<TimeSlot>();

// ---- FACILITY TIME SLOTS ----

// Banjara Hills: Mon-Sat 8AM-8PM
for (Integer day = 1; day <= 6; day++) {
    timeSlots.add(new TimeSlot(
        OperatingHoursId = ohMap.get('Banjara Hills Facility Hours'),
        DayOfWeek = dayNames.get(day),
        StartTime = Time.newInstance(8, 0, 0, 0),
        EndTime = Time.newInstance(20, 0, 0, 0),
        Type = 'Normal'
    ));
}

// Jubilee Hills: Mon-Sat 8AM-6PM
for (Integer day = 1; day <= 6; day++) {
    timeSlots.add(new TimeSlot(
        OperatingHoursId = ohMap.get('Jubilee Hills Facility Hours'),
        DayOfWeek = dayNames.get(day),
        StartTime = Time.newInstance(8, 0, 0, 0),
        EndTime = Time.newInstance(18, 0, 0, 0),
        Type = 'Normal'
    ));
}

// HITEC City: Mon-Sat 7AM-7PM
for (Integer day = 1; day <= 6; day++) {
    timeSlots.add(new TimeSlot(
        OperatingHoursId = ohMap.get('HITEC City Facility Hours'),
        DayOfWeek = dayNames.get(day),
        StartTime = Time.newInstance(7, 0, 0, 0),
        EndTime = Time.newInstance(19, 0, 0, 0),
        Type = 'Normal'
    ));
}

// Indiranagar: Mon-Sat 8AM-8PM
for (Integer day = 1; day <= 6; day++) {
    timeSlots.add(new TimeSlot(
        OperatingHoursId = ohMap.get('Indiranagar Facility Hours'),
        DayOfWeek = dayNames.get(day),
        StartTime = Time.newInstance(8, 0, 0, 0),
        EndTime = Time.newInstance(20, 0, 0, 0),
        Type = 'Normal'
    ));
}

// Whitefield: Mon-Sat 9AM-6PM
for (Integer day = 1; day <= 6; day++) {
    timeSlots.add(new TimeSlot(
        OperatingHoursId = ohMap.get('Whitefield Facility Hours'),
        DayOfWeek = dayNames.get(day),
        StartTime = Time.newInstance(9, 0, 0, 0),
        EndTime = Time.newInstance(18, 0, 0, 0),
        Type = 'Normal'
    ));
}

// Nungambakkam: Mon-Sat 8AM-8PM
for (Integer day = 1; day <= 6; day++) {
    timeSlots.add(new TimeSlot(
        OperatingHoursId = ohMap.get('Nungambakkam Facility Hours'),
        DayOfWeek = dayNames.get(day),
        StartTime = Time.newInstance(8, 0, 0, 0),
        EndTime = Time.newInstance(20, 0, 0, 0),
        Type = 'Normal'
    ));
}

// Bandra: Mon-Sat 8AM-7PM
for (Integer day = 1; day <= 6; day++) {
    timeSlots.add(new TimeSlot(
        OperatingHoursId = ohMap.get('Bandra Facility Hours'),
        DayOfWeek = dayNames.get(day),
        StartTime = Time.newInstance(8, 0, 0, 0),
        EndTime = Time.newInstance(19, 0, 0, 0),
        Type = 'Normal'
    ));
}

// Saket: Mon-Sat 8AM-8PM + Sun 9AM-1PM
for (Integer day = 1; day <= 6; day++) {
    timeSlots.add(new TimeSlot(
        OperatingHoursId = ohMap.get('Saket Facility Hours'),
        DayOfWeek = dayNames.get(day),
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

// ---- DOCTOR TIME SLOTS ----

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

// Dr. Vivek Menon: Mon-Fri 9AM-1PM
for (Integer day = 1; day <= 5; day++) {
    timeSlots.add(new TimeSlot(
        OperatingHoursId = ohMap.get('Dr. Vivek Menon Clinic Hours'),
        DayOfWeek = dayNames.get(day),
        StartTime = Time.newInstance(9, 0, 0, 0),
        EndTime = Time.newInstance(13, 0, 0, 0),
        Type = 'Normal'
    ));
}

// Dr. Kavya Iyer: Mon-Fri 10AM-4PM
for (Integer day = 1; day <= 5; day++) {
    timeSlots.add(new TimeSlot(
        OperatingHoursId = ohMap.get('Dr. Kavya Iyer Clinic Hours'),
        DayOfWeek = dayNames.get(day),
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

// Dr. Arjun Nair: Mon-Fri 10AM-2PM
for (Integer day = 1; day <= 5; day++) {
    timeSlots.add(new TimeSlot(
        OperatingHoursId = ohMap.get('Dr. Arjun Nair Clinic Hours'),
        DayOfWeek = dayNames.get(day),
        StartTime = Time.newInstance(10, 0, 0, 0),
        EndTime = Time.newInstance(14, 0, 0, 0),
        Type = 'Normal'
    ));
}

// Dr. Deepa Krishnan: Mon-Fri 9AM-1PM
for (Integer day = 1; day <= 5; day++) {
    timeSlots.add(new TimeSlot(
        OperatingHoursId = ohMap.get('Dr. Deepa Krishnan Clinic Hours'),
        DayOfWeek = dayNames.get(day),
        StartTime = Time.newInstance(9, 0, 0, 0),
        EndTime = Time.newInstance(13, 0, 0, 0),
        Type = 'Normal'
    ));
}

// Dr. Neha Patil: Mon-Fri 10AM-4PM, Sat 10AM-1PM
for (Integer day = 1; day <= 5; day++) {
    timeSlots.add(new TimeSlot(
        OperatingHoursId = ohMap.get('Dr. Neha Patil Clinic Hours'),
        DayOfWeek = dayNames.get(day),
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
        DayOfWeek = dayNames.get(day),
        StartTime = Time.newInstance(9, 0, 0, 0),
        EndTime = Time.newInstance(15, 0, 0, 0),
        Type = 'Normal'
    ));
}

insert timeSlots;
System.debug('✅ Step 10b Complete: Inserted ' + timeSlots.size() + ' time slots');
