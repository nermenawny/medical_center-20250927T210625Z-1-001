import 'package:flutter/material.dart';

class DoctorAppointmentScreen extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Doctor Appointment")),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: GridView.count(
          crossAxisCount: 2,
          crossAxisSpacing: 10,
          mainAxisSpacing: 10,
          children: [
            _buildCard("Digestive System & Liver", "https://via.placeholder.com/150"),
            _buildCard("Allergy & Immunity", "https://via.placeholder.com/150"),
            _buildCard("Dermatology (Skin Diseases)", "https://via.placeholder.com/150"),
            _buildCard("Nervous System", "https://via.placeholder.com/150"),
            _buildCard("Endocrine System & Diabetes", "https://via.placeholder.com/150"),
          ],
        ),
      ),
    );
  }

  Widget _buildCard(String title, String imageUrl) {
    return Card(
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          Expanded(child: Image.network(imageUrl, fit: BoxFit.cover)),
          Padding(
            padding: const EdgeInsets.all(8.0),
            child: Text(title, textAlign: TextAlign.center, style: const TextStyle(fontWeight: FontWeight.bold)),
          ),
        ],
      ),
    );
  }
}
