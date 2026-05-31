import 'package:flutter/material.dart';
import 'package:medical_center/presentation/ui/home/home_screen.dart';

class SuccessScreen extends StatelessWidget {
  const SuccessScreen({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(Icons.check_circle, color: Colors.green, size: 80),
            SizedBox(height: 20),
            Text("Success", style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold)),
            Text("You have successfully reset your password."),
            SizedBox(height: 20),
            ElevatedButton(
              onPressed: () {
                Navigator.pushReplacement(
                  context,
                  MaterialPageRoute(builder: (context) => HomeScreen()),
                );
              },
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.green,
                padding: const EdgeInsets.symmetric(vertical: 12, horizontal: 40),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(30),
                ),
              ),
              child: const Text("Go to Home", style: TextStyle(fontSize: 18, color: Colors.white)),
            ),
            const SizedBox(height: 20),
            
            // نص "Or sign in with" مع خط على الجانبين
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Expanded(child: Divider(thickness: 1, color: Colors.grey[400])),
                const Padding(
                  padding: EdgeInsets.symmetric(horizontal: 10),
                  child: Text("OR", style: TextStyle(fontSize: 16, color: Colors.grey)),
                ),
                Expanded(child: Divider(thickness: 1, color: Colors.grey[400])),
              ],
            ),
            const SizedBox(height: 20),
            
            // أزرار تسجيل الدخول عبر وسائل التواصل الاجتماعي
            _buildSocialButton("Sign in with Google", "assets/google.png", Colors.white, Colors.black),
            const SizedBox(height: 12),
            _buildSocialButton("Sign in with Apple", "assets/apple.png", Colors.black, Colors.white),
            const SizedBox(height: 12),
            _buildSocialButton("Sign in with Facebook", "assets/facebook.png", Colors.blue, Colors.white),
          ],
        ),
      ),
    );
  }

  Widget _buildSocialButton(String text, String asset, Color bgColor, Color textColor) {
    return ElevatedButton(
      onPressed: () {
        // تنفيذ تسجيل الدخول عبر الوسائط الاجتماعية
      },
      style: ElevatedButton.styleFrom(
        backgroundColor: bgColor,
        padding: const EdgeInsets.symmetric(vertical: 10, horizontal: 60),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(30)),
        minimumSize: const Size(double.infinity, 50),
      ),
      child: Row(
        children: [
          CircleAvatar(
            backgroundImage: AssetImage(asset),
            radius: 15,
            backgroundColor: Colors.transparent,
          ),
          const SizedBox(width: 15),
          Expanded(
            child: Text(
              text,
              textAlign: TextAlign.center,
              style: TextStyle(fontSize: 16, color: textColor, fontWeight: FontWeight.bold),
            ),
          ),
        ],
      ),
    );
  }
}
