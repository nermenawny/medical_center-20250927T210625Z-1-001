
import 'package:bloc/bloc.dart';
import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';
import 'package:jwt_decoder/jwt_decoder.dart';
import 'package:medical_center/Core/api/api_consumer.dart';
import 'package:medical_center/Core/api/database/cachehelper.dart';
import 'package:medical_center/Core/api/endpoints.dart';
import 'package:medical_center/Core/functions/uploadimg_toApi.dart';
import 'package:medical_center/Core/models/signin_model.dart';
import 'package:medical_center/Data/models/user_model.dart';
import 'package:meta/meta.dart';

part 'auth_cubit_state.dart';

class AuthCubit extends Cubit<AuthCubitState> {
  AuthCubit(this.api) : super(AuthCubitInitial());
  final ApiConsumer api;

  final TextEditingController email = TextEditingController();
  final TextEditingController password = TextEditingController();
  final TextEditingController name = TextEditingController();
  final TextEditingController emailup = TextEditingController();
  final TextEditingController passwordup = TextEditingController();
  final TextEditingController confirmPassword = TextEditingController();
  final TextEditingController gender = TextEditingController();
  final TextEditingController phone = TextEditingController();
  final TextEditingController age = TextEditingController();
  final TextEditingController otpController = TextEditingController();
  final TextEditingController newPassword = TextEditingController();
  final TextEditingController confirmNewPassword = TextEditingController();
  final TextEditingController forgotPasswordInput = TextEditingController();

  SigninModel? user;
  XFile? profileImage;
  String? otpToken;

  Future<void> sendOtp({required bool isEmail, required String input}) async {
    try {
      emit(SendOtpLoading());
      final response = await api.get(
        isEmail ? Endpoints.sendOtpEmail(input) : Endpoints.sendOtpPhone(input),
      );
      otpToken = response[ApiKey.otpToken];
      emit(SendOtpSuccess());
    } catch (e) {
      emit(SendOtpError(message: e.toString()));
    }
  }

  Future<void> verifyOtp(String otp) async {
    try {
      emit(VerifyOtpLoading());
      // Assuming the API requires a POST request to verify OTP with the token
      await api.post(
        Endpoints.resetPassword,
        data: {
          ApiKey.otpToken: otpToken,
          'otp': otp,
        },
      );
      emit(VerifyOtpSuccess());
    } catch (e) {
      emit(VerifyOtpError(message: e.toString()));
    }
  }

  Future<void> resetPassword() async {
    try {
      emit(ResetPasswordLoading());
      await api.post(
        Endpoints.resetPassword,
        data: {
          ApiKey.otpToken: otpToken,
          ApiKey.newPassword: newPassword.text,
          ApiKey.confirmNewPassword: confirmNewPassword.text,
        },
      );
      emit(ResetPasswordSuccess());
    } catch (e) {
      emit(ResetPasswordError(message: e.toString()));
    }
  }

  Future<void> uploadImage(XFile img) async {
    try {
      profileImage = img;
      emit(Uploadimage());
      final formData = FormData.fromMap({
        ApiKey.profilpic: await UploadImagetoApi(img),
      });
      await api.post(Endpoints.addProfilePicture, data: formData);
      emit(ProfilePictureUploaded());
    } catch (e) {
      emit(AuthError(message: e.toString()));
    }
  }

  Future<void> deleteProfilePicture() async {
    try {
      await api.delete(Endpoints.deleteProfilePicture);
      profileImage = null;
      emit(ProfilePictureDeleted());
    } catch (e) {
      emit(AuthError(message: e.toString()));
    }
  }

  Future<void> signIn() async {
    try {
      emit(AuthLoading());
      final res = await api.post(
        Endpoints.signIn,
        data: {
          ApiKey.email: email.text.trim(),
          ApiKey.password: password.text,
        },
      );
      user = SigninModel.fromJson(res);
      await CacheHelper.saveData(key: ApiKey.token, value: user!.token);
      emit(AUthSuccess());
    } catch (e) {
      emit(AuthError(message: e.toString()));
    }
  }

  Future<void> signUp() async {
    try {
      emit(SignUpLoading());
      final response = await api.post(
        Endpoints.signUp,
        data: {
          ApiKey.name: name.text.trim(),
          ApiKey.email: emailup.text.trim(),
          ApiKey.password: passwordup.text,
          ApiKey.phoneNumber: phone.text.trim(),
          ApiKey.confirmPassword: confirmPassword.text,
          ApiKey.gender: int.parse(gender.text),
          ApiKey.age: int.parse(age.text),
          if (profileImage != null) ApiKey.profilpic: await UploadImagetoApi(profileImage!),
        },
      );
      emit(SignUpSuccess());
    } catch (e) {
      emit(SignUpError(message: e.toString()));
    }
  }

  Future<void> getUserData() async {
    try {
      emit(GetUserLoading());
      final response = await api.get(Endpoints.userInfo());
      emit(GetUserSuccess(user: UserModel.fromJson(response)));
    } catch (e) {
      emit(GetUserError(message: e.toString()));
    }
  }
}
