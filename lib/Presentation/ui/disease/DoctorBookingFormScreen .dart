import 'package:flutter/material.dart';

class DoctorBookingFormScreen extends StatefulWidget {
  final String doctorName;
  final String doctorImage;

  const DoctorBookingFormScreen({
    required this.doctorName,
    required this.doctorImage,
  });

  @override
  _DoctorBookingFormScreenState createState() => _DoctorBookingFormScreenState();
}

class _DoctorBookingFormScreenState extends State<DoctorBookingFormScreen> {
  final _formKey = GlobalKey<FormState>();
  final TextEditingController _nameController = TextEditingController();
  final TextEditingController _phoneController = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Booking Form")),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: SingleChildScrollView(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.start,
            //crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Column to display the doctor's image and name below it
              Center(
                child: Column(
                  children: [
                    // Doctor's image
                    ClipRRect(
                      borderRadius: BorderRadius.circular(12),
                      child: Image.network(
                        widget.doctorImage,
                        height: 300, // Set a fixed height for the image
                        width: 200,  // Set a fixed width for the image
                        fit: BoxFit.cover, // Ensure the image maintains aspect ratio
                      ),
                    ),
                    const SizedBox(height: 16),
                    // Doctor's name under the image
                    Text(
                      widget.doctorName,
                      style: const TextStyle(
                        fontSize: 24,
                        fontWeight: FontWeight.bold,
                        color: Colors.teal,
                      ),
                    ),
                    const SizedBox(height: 32),
                  ],
                ),
              ),

              // Form to enter name and phone number
              Form(
                key: _formKey,
                child: Column(
                  children: [
                    // Name TextFormField
                    TextFormField(
                      controller: _nameController,
                      decoration: const InputDecoration(
                        labelText: "Your Name",
                        border: OutlineInputBorder(),
                        contentPadding: EdgeInsets.symmetric(vertical: 10, horizontal: 12), // Padding for text field
                      ),
                      validator: (value) {
                        if (value == null || value.isEmpty) {
                          return 'Please enter your name';
                        }
                        return null;
                      },
                    ),
                    const SizedBox(height: 32),
                    
                    // Phone Number TextFormField
                    TextFormField(
                      controller: _phoneController,
                      decoration: const InputDecoration(
                        labelText: "Phone Number",
                        border: OutlineInputBorder(),
                        contentPadding: EdgeInsets.symmetric(vertical: 10, horizontal: 12), // Padding for text field
                      ),
                      keyboardType: TextInputType.phone,
                      validator: (value) {
                        if (value == null || value.isEmpty) {
                          return 'Please enter your phone number';
                        }
                        return null;
                      },
                    ),
                    const SizedBox(height: 32),
                    
                    // Row containing the Confirm and Cancel buttons
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                      children: [
                        // Confirm Button
                        ElevatedButton(
                          style: ElevatedButton.styleFrom(backgroundColor: Colors.green),
                          onPressed: () {
                            if (_formKey.currentState!.validate()) {
                              // If form is valid, show confirmation dialog
                              showDialog(
                                context: context,
                                builder: (context) {
                                  return AlertDialog(
                                    title: const Text("Booking Confirmed"),
                                    content: Text("You have successfully booked with ${widget.doctorName},The CareFirst will contact you soon for confirmation.",style: TextStyle(fontSize: 16,),),
                                    actions: [
                                      TextButton(
                                        onPressed: () {
                                          Navigator.pop(context);
                                          Navigator.pop(context); // Go back to the previous screen
                                        },
                                        child: const Text("OK"),
                                      ),
                                    ],
                                  );
                                },
                              );
                            }
                          },
                          child: const Text("Confirm",style: TextStyle(color: Colors.black),),
                        ),
                        // Cancel Button
                        ElevatedButton(
                          style: ElevatedButton.styleFrom(backgroundColor: Colors.red),
                          onPressed: () {
                            // Go back to the previous screen without confirming
                            Navigator.pop(context);
                          },
                          child: const Text("Cancel",style: TextStyle(color: Colors.black),),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
