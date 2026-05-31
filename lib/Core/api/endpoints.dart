
class Endpoints {
  static const String baseUrl = "http://carefirstapp.runasp.net/";
  static const String signIn = "user/Login";
  static const String signUp = "user/create";
  static String userInfo() {
    return "user/info";
  }
  static String sendOtpPhone(String phone) {
    return "user/Forget/password/phone/$phone";
  }
  static String sendOtpEmail(String email) {
    return "user/Forget/password/email/$email";
  }
  static const String resetPassword = "user/resetPassword";
  static const String addDoctorReview = "User/Review/{doctorId}";
  static const String addProfilePicture = "User/picture";
  static const String deleteProfilePicture = "User/picture";
  static const String updateProfilePicture = "User/picture";
}

class ApiKey {
  static const String token = "token";
  static const String email = "Email";
  static const String password = "Password";
  static const String name = "Name";
  static const String phoneNumber = "PhoneNumber";
  static const String confirmPassword = "ConfirmPassword";
  static const String gender = "Gender";
  static const String age = "Age";
  static const String rating = "Rating";
  static const String comment = "Comment";
  static const String otpToken = "Token";
  static const String profilpic = "file";
  static const String newPassword = "NewPassword";
  static const String confirmNewPassword = "ConfirmNewPassword";
}