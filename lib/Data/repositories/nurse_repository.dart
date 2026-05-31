import '../models/nurse_model.dart';

class NurseRepository {
  Future<List<NurseModel>> getNurses() async {
    await Future.delayed(Duration(seconds: 2));
    return [
      NurseModel(id: '1', name: 'Nurse A', specialization: 'ICU', rating: 4.8),
      NurseModel(id: '2', name: 'Nurse B', specialization: 'Emergency', rating: 4.5),
    ];
  }
}
