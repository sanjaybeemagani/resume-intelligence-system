// ignore: depend_on_referenced_packages
import 'package:flutter/material.dart';
import '../../models/resume_model.dart';
import '../../services/pdf_service.dart';

class ResumePreviewScreen extends StatelessWidget {

  final ResumeModel resume;

  const ResumePreviewScreen({
    super.key,
    required this.resume, required String name, required String email, required String address, required String phone,
  });

  @override
  Widget build(BuildContext context) {

    return Scaffold(

      appBar: AppBar(
        title: const Text("Resume Preview"),
        backgroundColor: Colors.red,
      ),

      body: SingleChildScrollView(

        padding: const EdgeInsets.all(16),

        child: Container(
          padding: const EdgeInsets.all(20),
          color: Colors.white,

          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,

            children: [

              Text(
                resume.name,
                style: const TextStyle(
                  fontSize: 24,
                  fontWeight: FontWeight.bold,
                ),
              ),

              const SizedBox(height: 5),

              Text(resume.address),

              const SizedBox(height: 5),

              Text("${resume.email} | ${resume.phone}"),

              const Divider(thickness: 2),

              sectionTitle("Career Objective"),

              Text(resume.objective),

              const SizedBox(height: 15),

              sectionTitle("Skills"),

              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: resume.skills
                    .map((skill) => Text("• $skill"))
                    .toList(),
              ),

              const SizedBox(height: 15),

              sectionTitle("Achievements"),

              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: resume.achievements
                    .map((a) => Text("• $a"))
                    .toList(),
              ),

              const SizedBox(height: 20),

              sectionTitle("Declaration"),

              Text(resume.declaration),

              const SizedBox(height: 30),

              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,

                children: [

                  Text("Place: ${resume.place}"),

                  Text("Date: ${resume.date}"),

                ],
              ),

              const SizedBox(height: 40),

              const Align(
                alignment: Alignment.centerRight,
                child: Text("Signature"),
              ),

              const SizedBox(height: 30),

              Center(
                child: ElevatedButton(
  onPressed: () {
    PdfService.generateResume(resume);
   
  },
  child: const Text("DOWNLOAD PDF"),
),
              )

            ],
          ),
        ),
      ),
    );
  }

  Widget sectionTitle(String title) {
    return Padding(
      padding: const EdgeInsets.only(top: 10, bottom: 5),
      child: Text(
        title,
        style: const TextStyle(
          fontSize: 18,
          fontWeight: FontWeight.bold,
        ),
      ),
    );
  }
}