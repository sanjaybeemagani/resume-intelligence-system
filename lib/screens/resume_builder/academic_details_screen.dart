import 'package:flutter/material.dart';
import '../../models/resume_model.dart';
import 'work_experience_screen.dart';

class AcademicDetailsScreen extends StatefulWidget {

  final ResumeModel resume;

  const AcademicDetailsScreen({
    super.key,
    required this.resume,
  });

  @override
  State<AcademicDetailsScreen> createState() => _AcademicDetailsScreenState();
}

class _AcademicDetailsScreenState extends State<AcademicDetailsScreen> {

  List<Widget> educationList = [];

  @override
  void initState() {
    super.initState();
    addEducation();
  }

  void addEducation() {
    setState(() {
      educationList.add(
        Card(
          elevation: 3,
          margin: const EdgeInsets.only(bottom: 15),
          child: Padding(
            padding: const EdgeInsets.all(12),
            child: Column(
              children: [

                const TextField(
                  decoration: InputDecoration(
                    labelText: "Course / Degree",
                  ),
                ),

                const TextField(
                  decoration: InputDecoration(
                    labelText: "School / College / University",
                  ),
                ),

                Row(
                  children: [

                    const Expanded(
                      child: TextField(
                        decoration: InputDecoration(
                          labelText: "Marks %",
                        ),
                      ),
                    ),

                    const SizedBox(width: 10),

                    const Expanded(
                      child: TextField(
                        decoration: InputDecoration(
                          labelText: "Year of Passing",
                        ),
                      ),
                    ),

                  ],
                ),

                const SizedBox(height: 10),

              ],
            ),
          ),
        ),
      );
    });
  }

  @override
  Widget build(BuildContext context) {

    return Scaffold(

      appBar: AppBar(
        title: const Text("Academic Details"),
        backgroundColor: Colors.red,
      ),

      body: Padding(
        padding: const EdgeInsets.all(16),

        child: Column(
          children: [

            Expanded(
              child: ListView(
                children: educationList,
              ),
            ),

            FloatingActionButton(
              backgroundColor: Colors.red,
              onPressed: addEducation,
              child: const Icon(Icons.add),
            ),

            const SizedBox(height: 15),

            ElevatedButton(
              onPressed: () {

                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) =>
                        WorkExperienceScreen(resume: widget.resume),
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