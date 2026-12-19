import 'package:flutter/material.dart';
import '../../models/resume_model.dart';
import 'skills_interests_screen.dart';

class ProjectDetailsScreen extends StatefulWidget {

  final ResumeModel resume;

  const ProjectDetailsScreen({
    super.key,
    required this.resume,
  });

  @override
  State<ProjectDetailsScreen> createState() => _ProjectDetailsScreenState();
}

class _ProjectDetailsScreenState extends State<ProjectDetailsScreen> {

  List<Widget> projectList = [];

  @override
  void initState() {
    super.initState();
    addProject();
  }

  void addProject() {
    setState(() {
      projectList.add(
        Card(
          elevation: 3,
          margin: const EdgeInsets.only(bottom: 15),
          child: Padding(
            padding: const EdgeInsets.all(12),
            child: Column(
              children: [

                const TextField(
                  decoration: InputDecoration(
                    labelText: "Project Title",
                  ),
                ),

                const TextField(
                  decoration: InputDecoration(
                    labelText: "Description",
                  ),
                  maxLines: 3,
                ),

                Row(
                  children: [

                    const Expanded(
                      child: TextField(
                        decoration: InputDecoration(
                          labelText: "Duration",
                        ),
                      ),
                    ),

                    const SizedBox(width: 10),

                    const Expanded(
                      child: TextField(
                        decoration: InputDecoration(
                          labelText: "Role",
                        ),
                      ),
                    ),

                  ],
                ),

                const TextField(
                  decoration: InputDecoration(
                    labelText: "Team Size",
                  ),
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
        title: const Text("Project Details"),
        backgroundColor: Colors.red,
      ),

      body: Padding(
        padding: const EdgeInsets.all(16),

        child: Column(
          children: [

            Expanded(
              child: ListView(
                children: projectList,
              ),
            ),

            FloatingActionButton(
              backgroundColor: Colors.red,
              onPressed: addProject,
              child: const Icon(Icons.add),
            ),

            const SizedBox(height: 15),

            ElevatedButton(
              onPressed: () {

                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) =>
                        SkillsInterestsScreen(resume: widget.resume),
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