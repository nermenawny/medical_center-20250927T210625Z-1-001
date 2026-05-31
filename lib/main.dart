import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:medical_center/Core/api/database/cachehelper.dart';
import 'package:medical_center/Core/api/dio_consumer.dart';
import 'package:medical_center/Presentation/cubit/auth_cubit_cubit.dart';
import 'package:medical_center/Presentation/ui/auth/login_screen.dart';
import 'package:medical_center/Presentation/ui/auth/signup_screen.dart';
import 'package:medical_center/Presentation/ui/home/doctor_list_screen.dart';
import 'package:medical_center/Presentation/ui/home/home_screen.dart';
import 'package:medical_center/Presentation/ui/onboarding/onboarding_screen.dart';
import 'package:medical_center/Presentation/ui/profile/edit_profile_screen.dart';
import 'package:medical_center/Presentation/ui/profile/user_profile_screen.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await CacheHelper.init(); // Initialize SharedPreferences for token storage
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => AuthCubit(DioConsumer(dio: Dio())), // Provide AuthCubit globally
      child: MaterialApp(
        debugShowCheckedModeBanner: false,
        title: 'Medical Center',
        theme: ThemeData(
          primarySwatch: Colors.blue,
        ),
        initialRoute: '/', // Start with onboarding screen
        routes: {
          '/': (context) => const OnboardingScreen(),
          '/login': (context) => const LoginScreen(),
          '/signup': (context) => const SignupScreen(),
          '/home': (context) =>  HomeScreen(),
          '/profile': (context) =>  UserProfileScreen(),
          '/edit-profile': (context) =>  EditProfileScreen(),
          '/doctors': (context) =>  DoctorListScreen(),
        },
      ),
    );
  }
}