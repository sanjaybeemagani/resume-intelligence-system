import 'package:flutter/material.dart';
import '../../models/resume_model.dart';
import '../resume_preview/resume_preview_screen.dart';

class AchievementsScreen extends StatefulWidget {

  final ResumeModel resume;

  const AchievementsScreen({
    super.key,
    required this.resume,
  });

  @override
  State<AchievementsScreen> createState() => _AchievementsScreenState();
}

class _AchievementsScreenState extends State<AchievementsScreen> {

  List<TextEditingController> achievementControllers = [];

  final objectiveController = TextEditingController();
  final declarationController = TextEditingController();
  final placeController = TextEditingController();
  final dateController = TextEditingController();

  @override
  void initState() {
    super.initState();
    addAchievement();
  }

  void addAchievement() {
    setState(() {
      achievementControllers.add(TextEditingController());
    });
  }

  @override
  Widget build(BuildContext context) {

    return Scaffold(

      appBar: AppBar(
        title: const Text("Achievements & Declaration"),
        backgroundColor: Colors.red,
      ),

      body: SingleChildScrollView(

        padding: const EdgeInsets.all(16),

        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,

          children: [

            const Text(
              "Achievements",
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),

            const SizedBox(height: 10),

            Column(
              children: achievementControllers.map((controller) {
                return Padding(
                  padding: const EdgeInsets.only(bottom: 10),
                  child: TextField(
                    controller: controller,
                    decoration: const InputDecoration(
                      labelText: "Achievement",
                    ),
                  ),
                );
              }).toList(),
            ),

            IconButton(
              onPressed: addAchievement,
              icon: const Icon(Icons.add),
            ),

            const SizedBox(height: 20),

            const Text(
              "Career Objective",
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),

            TextField(
              controller: objectiveController,
              maxLines: 3,
              decoration: const InputDecoration(
                hintText: "Enter your career objective",
              ),
            ),

            const SizedBox(height: 20),

            const Text(
              "Declaration",
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),

            TextField(
              controller: declarationController,
              maxLines: 3,
              decoration: const InputDecoration(
                hintText: "Enter declaration",
              ),
            ),

            const SizedBox(height: 20),

            Row(
              children: [

                Expanded(
                  child: TextField(
                    controller: placeController,
                    decoration: const InputDecoration(
                      labelText: "Place",
                    ),
                  ),
                ),

                const SizedBox(width: 10),

                Expanded(
                  child: TextField(
                    controller: dateController,
                    decoration: const InputDecoration(
                      labelText: "Date",
                    ),
                  ),
                ),

              ],
            ),

            const SizedBox(height: 30),

            Center(
              child: ElevatedButton(
                onPressed: () {

                  // Save achievements
                  widget.resume.achievements =
                      achievementControllers.map((c) => c.text).toList();

                  // Save other fields
                  widget.resume.objective = objectiveController.text;
                  widget.resume.declaration = declarationController.text;
                  widget.resume.place = placeController.text;
                  widget.resume.date = dateController.text;

                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (context) =>
                          ResumePreviewScreen(resume: widget.resume, name: '', email: '', phone: '', address: '',),
                    ),
                  );

                },
                child: const Text("GENERATE RESUME"),
              ),
            )

          ],
        ),
      ),
    );
  }
}