
import 'package:flutter/material.dart';
import 'contact_info_screen.dart';

class TemplateSelectScreen extends StatelessWidget {
  const TemplateSelectScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Select Resume Template"),
        backgroundColor: Colors.red,
        centerTitle: true,
      ),

      body: Padding(
        padding: const EdgeInsets.all(16),

        child: Column(
          children: [

            Card(
              elevation: 4,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(12),
              ),

              child: Padding(
                padding: const EdgeInsets.all(20),

                child: Column(
                  children: [

                    const Icon(
                      Icons.description,
                      size: 60,
                      color: Colors.green,
                    ),

                    const SizedBox(height: 10),

                    const Text(
                      "Professional Resume Template",
                      style: TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                      ),
                    ),

                    const SizedBox(height: 15),

                    ElevatedButton(
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Colors.green,
                      ),

                      onPressed: () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (context) =>
                                const ContactInfoScreen(),
                          ),
                        );
                      },

                      child: const Text("Use Template"),
                    )

                  ],
                ),
              ),
            ),

          ],
        ),
      ),
    );
  }
}