class Doctor {
  final String name;
  final String speciality;
  final double rating;
  final int years;
  final int patients;
  final String avatar; // asset path sau network

  const Doctor({
    required this.name,
    required this.speciality,
    required this.rating,
    required this.years,
    required this.patients,
    required this.avatar,
  });
}
