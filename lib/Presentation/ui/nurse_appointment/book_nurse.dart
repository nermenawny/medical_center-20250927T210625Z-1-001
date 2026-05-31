import 'package:flutter/material.dart';
import 'package:flutter/services.dart'; // لاستيراد TextInputFormatter
import 'package:medical_center/Presentation/ui/nurse_appointment/nursebook_success.dart';

class NurseBookingScreen extends StatelessWidget {
  final String name;
  final String image;

  const NurseBookingScreen({super.key, required this.name, required this.image});

  @override
  Widget build(BuildContext context) {
    final TextEditingController nameController = TextEditingController();
    final TextEditingController phoneController = TextEditingController();
    final _formKey = GlobalKey<FormState>(); // مفتاح للتحكم في الفورم

    return Scaffold(
      backgroundColor: Colors.white,
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Form(
          key: _formKey, // ربط الفورم بالمفتاح
          child: Column(
            children: [
              ClipRRect(
                borderRadius: BorderRadius.circular(12),
                child: Column(
                  children: [
                    Image.network(image, width: double.infinity, height: 150, fit: BoxFit.fitHeight),
                    const SizedBox(height: 10),
                    Text(name, style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
                  ],
                ),
              ),
              const SizedBox(height: 20),
              
              // حقل الاسم
              TextFormField(
                controller: nameController,
                decoration: InputDecoration(
                  labelText: "Your Name",
                  border: OutlineInputBorder(borderRadius: BorderRadius.circular(15)),
                ),
                validator: (value) {
                  if (value == null || value.isEmpty) {
                    return "Please enter your name";
                  }
                  return null;
                },
              ),
              const SizedBox(height: 15),
              
              // حقل رقم الهاتف
              TextFormField(
                controller: phoneController,
                keyboardType: TextInputType.phone,
                inputFormatters: [FilteringTextInputFormatter.digitsOnly], // منع الأحرف غير الرقمية
                decoration: InputDecoration(
                  labelText: "Phone Number",
                  border: OutlineInputBorder(borderRadius: BorderRadius.circular(15)),
                ),
                validator: (value) {
                  if (value == null || value.isEmpty) {
                    return "Please enter your phone number";
                  } else if (!RegExp(r'^[0-9]+$').hasMatch(value)) {
                    return "Please enter only numbers";
                  } else if (value.length < 10) {
                    return "Phone number must be at least 10 digits";
                  }
                  return null;
                },
              ),
              const SizedBox(height: 20),

              Row(
                mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                children: [
                  ElevatedButton(
                    style: ElevatedButton.styleFrom(backgroundColor: Colors.teal, foregroundColor: Colors.white),
                    onPressed: () {
                      if (_formKey.currentState!.validate()) {
                        // إذا كانت الحقول ممتلئة، انتقل لصفحة النجاح
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (context) => const BookingSuccessScreen(),
                          ),
                        );
                      }
                    },
                    child: const Text("Confirm"),
                  ),
                  ElevatedButton(
                    style: ElevatedButton.styleFrom(backgroundColor: Colors.red, foregroundColor: Colors.white),
                    onPressed: () {
                      Navigator.pop(context);
                    },
                    child: const Text("Cancel"),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}
