import 'doctor.dart';

class Hospital {
  final String id;
  final String name;
  final String address;
  final String phone;
  final String email;
  final String website;
  final double rating;
  final String specialty;
  final String location;
  final bool emergencyServices;
  final List<String> insurance;
  final String description;
  final List<Doctor> doctors;

  Hospital({
    required this.id,
    required this.name,
    required this.address,
    required this.phone,
    required this.email,
    required this.website,
    required this.rating,
    required this.specialty,
    required this.location,
    required this.emergencyServices,
    required this.insurance,
    required this.description,
    required this.doctors,
  });
}