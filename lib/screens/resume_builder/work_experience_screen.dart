import 'package:flutter/material.dart';
import '../../models/resume_model.dart';
import 'project_details_screen.dart';

class WorkExperienceScreen extends StatefulWidget {

  final ResumeModel resume;

  const WorkExperienceScreen({
    super.key,
    required this.resume,
  });

  @override
  State<WorkExperienceScreen> createState() => _WorkExperienceScreenState();
}

class _WorkExperienceScreenState extends State<WorkExperienceScreen> {

  List<Widget> experienceList = [];

  @override
  void initState() {
    super.initState();
    addExperience();
  }

  void addExperience() {
    setState(() {
      experienceList.add(
        Card(
          elevation: 3,
          margin: const EdgeInsets.only(bottom: 15),
          child: Padding(
            padding: const EdgeInsets.all(12),
            child: Column(
              children: [

                const TextField(
                  decoration: InputDecoration(
                    labelText: "Job Title",
                  ),
                ),

                const TextField(
                  decoration: InputDecoration(
                    labelText: "Company Name",
                  ),
                ),

                Row(
                  children: [

                    const Expanded(
                      child: TextField(
                        decoration: InputDecoration(
                          labelText: "Start Year",
                        ),
                      ),
                    ),

                    const SizedBox(width: 10),

                    const Expanded(
                      child: TextField(
                        decoration: InputDecoration(
                          labelText: "End Year",
                        ),
                      ),
                    ),

                  ],
                ),

                const TextField(
                  decoration: InputDecoration(
                    labelText: "Description",
                  ),
                  maxLines: 3,
                ),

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
        title: const Text("Work Experience"),
        backgroundColor: Colors.red,
      ),

      body: Padding(
        padding: const EdgeInsets.all(16),

        child: Column(
          children: [

            Expanded(
              child: ListView(
                children: experienceList,
              ),
            ),

            FloatingActionButton(
              backgroundColor: Colors.red,
              onPressed: addExperience,
              child: const Icon(Icons.add),
            ),

            const SizedBox(height: 15),

            ElevatedButton(
              onPressed: () {

                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) =>
                        ProjectDetailsScreen(resume: widget.resume),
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