// models/doctor_model.dart
class DoctorModel {
  final String id;
  final String name;
  final String specialty;
  final double rating;
  
  DoctorModel({
    required this.id,
    required this.name,
    required this.specialty,
    required this.rating,
  });
  
  factory DoctorModel.fromJson(Map<String, dynamic> json) {
    return DoctorModel(
      id: json['id'],
      name: json['name'],
      specialty: json['specialty'],
      rating: (json['rating'] as num).toDouble(),
    );
  }
  
  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'name': name,
      'specialty': specialty,
      'rating': rating,
    };
  }
}
