import 'package:flutter/material.dart';
import 'package:medical_center/Presentation/ui/nurse_appointment/book_nurse.dart';

class NurseSelectionScreen extends StatelessWidget {
  final List<Map<String, String>> nurses = [
    {"name": "Ali Khaled", "age": "28", "image": "assets/nurse/nurse1.jpg"},
    {"name": "Mazen Khaled", "age": "27", "image": "assets/nurse/nurse2.jpg"},
    {"name": "Toka Ayman", "age": "25", "image": "assets/nurse/nurse1.jpg"},
    {"name": "Ali Ayman", "age": "35", "image": "assets/nurse/nurse6.jpg"},
    {"name": "Sara Ahmed", "age": "30", "image": "assets/nurse/nurse2.jpg"},
    {"name": "Omar Hassan", "age": "29", "image": "assets/nurse/nurse5.jpg"},
    {"name": "Nora Mohamed", "age": "26", "image": "assets/nurse/nurse3.jpg"},
    {"name": "Mai Mostafa", "age": "32", "image": "assets/nurse/nurse4.jpg"},
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Specialized Home Nurse")),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: GridView.builder(
          physics: const AlwaysScrollableScrollPhysics(),
          gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
            crossAxisCount: 2,
            crossAxisSpacing: 10,
            mainAxisSpacing: 10,
            childAspectRatio: 0.7,
          ),
          itemCount: nurses.length,
          itemBuilder: (context, index) {
            return _buildNurseCard(
              context,
              nurses[index]["name"]!,
              nurses[index]["age"]!,
              nurses[index]["image"]!,
            );
          },
        ),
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

  Widget _buildNurseCard(BuildContext context, String name, String age, String imageUrl) {
    return Card(
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      child: Column(
        children: [
          ClipRRect(
            borderRadius: BorderRadius.zero,
            child: Image.asset(
              imageUrl, // استخدام Image.asset بدلاً من Image.network
              width: double.infinity,
              height: 180,
              fit: BoxFit.fitHeight,
            ),
          ),
          const SizedBox(height: 10),
          Text(
            "Name: $name",
            style: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
          ),
          Text(
            "Age: $age",
            style: const TextStyle(fontSize: 14),
          ),
          const SizedBox(height: 10),
          ElevatedButton(
            style: ElevatedButton.styleFrom(
              backgroundColor: Colors.teal, 
              foregroundColor: Colors.white,
            ),
            onPressed: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (context) => NurseBookingScreen(
                    name: name, 
                    image: imageUrl,
                  ),
                ),
              );
            },
            child: const Text("Booking"),
          ),
        ],
      ),
    );
  }
}
