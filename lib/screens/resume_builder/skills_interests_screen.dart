import 'package:flutter/material.dart';
import '../../models/resume_model.dart';
import 'achievements_screen.dart';

class SkillsInterestsScreen extends StatefulWidget {

  final ResumeModel resume;

  const SkillsInterestsScreen({
    super.key,
    required this.resume,
  });

  @override
  State<SkillsInterestsScreen> createState() => _SkillsInterestsScreenState();
}

class _SkillsInterestsScreenState extends State<SkillsInterestsScreen> {

  List<TextEditingController> skillControllers = [];
  List<TextEditingController> interestControllers = [];

  @override
  void initState() {
    super.initState();
    addSkill();
    addInterest();
  }

  void addSkill() {
    setState(() {
      skillControllers.add(TextEditingController());
    });
  }

  void addInterest() {
    setState(() {
      interestControllers.add(TextEditingController());
    });
  }

  @override
  Widget build(BuildContext context) {

    return Scaffold(

      appBar: AppBar(
        title: const Text("Skills & Interests"),
        backgroundColor: Colors.red,
      ),

      body: SingleChildScrollView(

        padding: const EdgeInsets.all(16),

        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,

          children: [

            const Text(
              "Skills",
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),

            const SizedBox(height: 10),

            Column(
              children: skillControllers.map((controller) {
                return Padding(
                  padding: const EdgeInsets.only(bottom: 10),
                  child: TextField(
                    controller: controller,
                    decoration: const InputDecoration(
                      labelText: "Skill",
                    ),
                  ),
                );
              }).toList(),
            ),

            IconButton(
              onPressed: addSkill,
              icon: const Icon(Icons.add),
            ),

            const SizedBox(height: 20),

            const Text(
              "Interests",
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),

            const SizedBox(height: 10),

            Column(
              children: interestControllers.map((controller) {
                return Padding(
                  padding: const EdgeInsets.only(bottom: 10),
                  child: TextField(
                    controller: controller,
                    decoration: const InputDecoration(
                      labelText: "Interest",
                    ),
                  ),
                );
              }).toList(),
            ),

            IconButton(
              onPressed: addInterest,
              icon: const Icon(Icons.add),
            ),

            const SizedBox(height: 30),

            ElevatedButton(
              onPressed: () {

                // Save skills to model
                widget.resume.skills = skillControllers
                    .map((c) => c.text)
                    .toList();

                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) =>
                        AchievementsScreen(resume: widget.resume),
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