import 'package:flutter/material.dart';
import 'package:medical_center/Presentation/ui/home/home_screen.dart'; // استيراد صفحة الهوم
import 'package:medical_center/Presentation/ui/nurse_appointment/nurse_details.dart';

class NurseAppointmentDetailsScreen extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.teal,
        title: const Text("Nurse Appointment", style: TextStyle(color: Colors.white)),
        centerTitle: true,
        leading: IconButton(
          icon: const Icon(Icons.home, color: Colors.white), // زر الرجوع للصفحة الرئيسية
          onPressed: () {
            Navigator.pushAndRemoveUntil(
              context,
              MaterialPageRoute(builder: (context) => HomeScreen()), // انتقل للصفحة الرئيسية
              (Route<dynamic> route) => false, // أزل جميع الصفحات السابقة
            );
          },
        ),
      ),
      body: Column(
        children: [
          // الصورة
          Expanded(
            flex: 4,
            child: Container(
              width: double.infinity,
              decoration: const BoxDecoration(
                image: DecorationImage(
                  image: AssetImage("assets/home_screen/Nurse_appointment.jpg"), // استخدم AssetImage بدل NetworkImage
                  fit: BoxFit.cover,
                ),
              ),
            ),
          ),
          // النصوص
          Expanded(
            flex: 5,
            child: Padding(
              padding: const EdgeInsets.all(16.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text(
                    "Specialized Home Nurse",
                    style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold, color: Colors.teal),
                  ),
                  const SizedBox(height: 10),
                  const Text(
                    "Focus:\nProvides advanced care for patients with specific health conditions like heart disease, diabetes, or respiratory disorders.",
                    style: TextStyle(fontSize: 16),
                  ),
                  const SizedBox(height: 10),
                  const Text(
                    "Duties:\n- Advanced care (e.g., injections, oxygen therapy, chemotherapy).\n- Monitoring and treating specific conditions at home.",
                    style: TextStyle(fontSize: 16),
                  ),
                  const Spacer(),
                  Align(
                    alignment: Alignment.centerRight,
                    child: FloatingActionButton(
                      backgroundColor: Colors.teal,
                      onPressed: () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (context) => NurseSelectionScreen(),
                          ),
                        );
                      },
                      child: const Icon(Icons.arrow_forward, color: Colors.white),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
      bottomNavigationBar: BottomNavigationBar(
        items: const [
          BottomNavigationBarItem(icon: Icon(Icons.home), label: ""),
          BottomNavigationBarItem(icon: Icon(Icons.circle), label: ""),
          BottomNavigationBarItem(icon: Icon(Icons.person), label: ""),
        ],
      ),
    );
  }
}
