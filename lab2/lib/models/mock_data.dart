import 'doctor.dart';

/// SPECIALITIES (păstrez cheile tale; 'icon' conține ACUM path-ul imaginii)
const specialities = [
  {'icon': 'assets/images/specialty_eye.png',           'label': 'Eye Specialist'},
  {'icon': 'assets/images/specialty_dentist.png',       'label': 'Dentist'},
  {'icon': 'assets/images/specialty_cardiologist.png',  'label': 'Cardiologist'},
  {'icon': 'assets/images/specialty_pulmonologist.png', 'label': 'Pulmonologist'},
];

/// QUICK ACTIONS (păstrez lista ta 'quickActions'; 'icon' devine path de imagine)
const quickActions = [
  {'icon': 'assets/images/book_appointment.png', 'label': 'Book Appointment'},
  {'icon': 'assets/images/video_consult.png',    'label': 'Instant Video'},
  {'icon': 'assets/images/medicines.png',        'label': 'Medicines'},
  {'icon': 'assets/images/lab_tests.png',        'label': 'Lab Tests'},
  {'icon': 'assets/images/emergency.png',        'label': 'Emergency'},
];

/// DOCTORI (schema ta cu Doctor + avatar = path imagine)
const doctors = [
  Doctor(
    name: 'Dr. Emma Kathrin',
    speciality: 'Cardiologist, MBBS',
    rating: 4.3,
    years: 14,
    patients: 125,
    avatar: 'assets/images/doctor_emma.png',
  ),
  Doctor(
    name: 'Dr. Ahmed Khan',
    speciality: 'General Practitioner',
    rating: 4.5,
    years: 9,
    patients: 92,
    avatar: 'assets/images/doctor_general1.png',
  ),
  Doctor(
    name: 'Dr. Warner Miller',
    speciality: 'General Practitioner',
    rating: 4.6,
    years: 12,
    patients: 140,
    avatar: 'assets/images/doctor_general2.png',
  ),
];
