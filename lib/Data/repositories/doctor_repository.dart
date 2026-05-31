// repositories/doctor_repository.dart
import '../models/doctor_model.dart';

class DoctorRepository {
  Future<List<DoctorModel>> getDoctors() async {
    await Future.delayed(Duration(seconds: 2));
    return [
      DoctorModel(id: '1', name: 'Dr. Smith', specialty: 'Cardiology', rating: 4.9),
      DoctorModel(id: '2', name: 'Dr. Jane', specialty: 'Neurology', rating: 4.7),
    ];
  }
}