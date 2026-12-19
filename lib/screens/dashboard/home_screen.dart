import 'package:flutter/material.dart';
import '/screens/resume_builder/template_select_screen.dart';
import 'upload_analysis_screen.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Resume Intelligence System"),
        centerTitle: true,
      ),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [

            ElevatedButton(
              onPressed: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (_) => const TemplateSelectScreen(),
                  ),
                );
              },
              child: const Text("Create Resume"),
            ),

            const SizedBox(height: 20),

            ElevatedButton(
              onPressed: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (_) => const UploadAnalysisScreen(),
                  ),
                );
              },
              child: const Text("Upload Resume & Analyze"),
            ),

          ],
        ),
      ),
    );
  }
}