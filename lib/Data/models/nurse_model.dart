class NurseModel {
  final String id;
  final String name;
  final String specialization;
  final double rating;
  
  NurseModel({
    required this.id,
    required this.name,
    required this.specialization,
    required this.rating,
  });
  
  factory NurseModel.fromJson(Map<String, dynamic> json) {
    return NurseModel(
      id: json['id'],
      name: json['name'],
      specialization: json['specialization'],
      rating: (json['rating'] as num).toDouble(),
    );
  }
  
  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'name': name,
      'specialization': specialization,
      'rating': rating,
    };
  }
}
