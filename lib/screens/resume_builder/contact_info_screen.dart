import 'package:flutter/material.dart';
import 'academic_details_screen.dart';
import '../../models/resume_model.dart';


class ContactInfoScreen extends StatefulWidget {
  const ContactInfoScreen({super.key});

  @override
  State<ContactInfoScreen> createState() => _ContactInfoScreenState();
}

class _ContactInfoScreenState extends State<ContactInfoScreen> {

  final nameController = TextEditingController();
  final addressController = TextEditingController();
  final emailController = TextEditingController();
  final phoneController = TextEditingController();

  @override
  Widget build(BuildContext context) {

    return Scaffold(

      appBar: AppBar(
        title: const Text("Contact Information"),
        backgroundColor: Colors.red,
      ),

      body: Padding(
        padding: const EdgeInsets.all(16),

        child: Column(

          children: [

            TextField(
              controller: nameController,
              decoration: const InputDecoration(
                labelText: "Name",
              ),
            ),

            TextField(
              controller: addressController,
              decoration: const InputDecoration(
                labelText: "Address",
              ),
            ),

            TextField(
              controller: emailController,
              decoration: const InputDecoration(
                labelText: "Email",
              ),
            ),

            TextField(
              controller: phoneController,
              decoration: const InputDecoration(
                labelText: "Mobile Number",
              ),
            ),

            const SizedBox(height: 20),

            ElevatedButton(
  onPressed: () {

    ResumeModel resume = ResumeModel(
      name: nameController.text,
      email: emailController.text,
      phone: phoneController.text,
      address: addressController.text,
      objective: "",
      declaration: "",
      place: "",
      date: "",
      skills: [],
      projects: [],
      achievements: [], academics: '', experience: '',
    );

    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => AcademicDetailsScreen(resume: resume),
      ),
    );

  },
  child: const Text("SAVE & NEXT"),
)

          ],
        ),
      ),
    );
  }
}