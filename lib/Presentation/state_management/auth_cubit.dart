// import 'package:flutter_bloc/flutter_bloc.dart';
// import 'package:medical_center/Logic/entities/user.dart';
// import '../../Data/repositories/auth_repository.dart';
// // import '../../domain/repositories/auth_repository.dart';
// // import '../../domain/entities/user.dart';

// class AuthCubit extends Cubit<User?> {
//   final AuthRepository authRepository;

//   AuthCubit(this.authRepository) : super(null);

//   Future<void> login(String email, String password) async {
//     final user = await authRepository.login(email, password);
//     emit(user);
//   }

//   Future<void> logout() async {
//     await authRepository.logout();
//     emit(null);
//   }
// }

// part of 'auth_cubit_cubit.dart';

// @immutable
// sealed class AuthState {}

// final class AuthInitial extends AuthState {}
// class AuthLoading extends AuthState{}
// class AUthSuccess extends AuthState{}
// class AuthError extends AuthState{
//   final String message ;

//   AuthError({required this.message});
// }
  // final TextEditingController email = TextEditingController();
  // final TextEditingController password = TextEditingController();
