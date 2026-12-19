import 'dart:convert';
import 'dart:html';
import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;

class UploadAnalysisScreen extends StatefulWidget {
  const UploadAnalysisScreen({super.key});

  @override
  State<UploadAnalysisScreen> createState() => _UploadAnalysisScreenState();
}

class _UploadAnalysisScreenState extends State<UploadAnalysisScreen> {

  File? selectedFile;

  int atsScore = 0;
  String predictedRole = "";
  List companies = [];

  bool loading = false;

  void pickFile() {
    FileUploadInputElement uploadInput = FileUploadInputElement();
    uploadInput.accept = ".pdf,.doc,.docx";

    uploadInput.click();

    uploadInput.onChange.listen((event) {
      final files = uploadInput.files;

      if (files!.isNotEmpty) {
        setState(() {
          selectedFile = files[0];
        });
      }
    });
  }

  Future analyzeResume() async {

    if (selectedFile == null) return;

    setState(() {
        loading = true;
    });

    var uri = Uri.parse("http://127.0.0.1:5000/analyze");

    var request = http.MultipartRequest("POST", uri);

    var reader = FileReader();
    reader.readAsArrayBuffer(selectedFile!);

    await reader.onLoad.first;

    var bytes = reader.result as List<int>;

    request.files.add(
      http.MultipartFile.fromBytes(
        "resume",
        bytes,
        filename: selectedFile!.name,
      ),
    );

    var response = await request.send();

    var responseData = await response.stream.bytesToString();

    var jsonData = jsonDecode(responseData);

    setState(() {
      atsScore = jsonData["ats_score"];
      predictedRole = jsonData["predicted_role"];
      companies = jsonData["recommended_companies"];
      loading = false;
    });
  }

  @override
  Widget build(BuildContext context) {

    return Scaffold(
      appBar: AppBar(
        title: const Text("Upload & Analyze Resume"),
      ),

      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [

            ElevatedButton(
              onPressed: pickFile,
              child: const Text("Select Resume"),
            ),

            const SizedBox(height: 20),

            ElevatedButton(
              onPressed: analyzeResume,
              child: const Text("Analyze Resume"),
            ),

            const SizedBox(height: 30),

            if (loading)
              const CircularProgressIndicator(),

            if (!loading && atsScore > 0)
              Column(
                children: [

                  Text(
                    "ATS Score: $atsScore",
                    style: const TextStyle(
                      fontSize: 22,
                      fontWeight: FontWeight.bold,
                    ),
                  ),

                  const SizedBox(height: 10),

                  Text(
                    "Predicted Role: $predictedRole",
                    style: const TextStyle(fontSize: 18),
                  ),

                  const SizedBox(height: 10),

                  const Text(
                    "Recommended Companies",
                    style: TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                    ),
                  ),

                  for (var company in companies)
                    Text(company)

                ],
              )

          ],
        ),
      ),
    );
  }
}