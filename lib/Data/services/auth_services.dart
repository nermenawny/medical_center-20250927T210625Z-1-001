// // services/auth_service.dart
// import '../models/user_model.dart';
// import 'api_service.dart';

// class AuthService {
//   final ApiService _apiService = ApiService();
  
//   Future<UserModel> login(String email, String password) async {
//     final response = await _apiService.getRequest('login?email=$email&password=$password');
//     return UserModel.fromJson(response);
//   }
// }
