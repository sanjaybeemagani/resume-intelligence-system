import 'package:pdf/pdf.dart';
import 'package:pdf/widgets.dart' as pw;
import '../models/resume_model.dart';
import 'package:printing/printing.dart';

class PdfService {

  static Future<void> generateResume(ResumeModel resume) async {

    final pdf = pw.Document();

    pdf.addPage(

      pw.Page(
        build: (pw.Context context) {

          return pw.Column(
            crossAxisAlignment: pw.CrossAxisAlignment.start,

            children: [

              pw.Text(
                resume.name,
                style: pw.TextStyle(
                  fontSize: 24,
                  fontWeight: pw.FontWeight.bold,
                ),
              ),

              pw.SizedBox(height: 5),

              pw.Text(resume.address),

              pw.Text("${resume.email} | ${resume.phone}"),

              pw.Divider(),

              pw.Text(
                "Career Objective",
                style: pw.TextStyle(fontWeight: pw.FontWeight.bold),
              ),

              pw.Text(resume.objective),

              pw.SizedBox(height: 10),

              pw.Text(
                "Skills",
                style: pw.TextStyle(fontWeight: pw.FontWeight.bold),
              ),

              pw.Column(
                children: resume.skills
                    .map((s) => pw.Text("• $s"))
                    .toList(),
              ),

              pw.SizedBox(height: 10),

              pw.Text(
                "Achievements",
                style: pw.TextStyle(fontWeight: pw.FontWeight.bold),
              ),

              pw.Column(
                children: resume.achievements
                    .map((a) => pw.Text("• $a"))
                    .toList(),
              ),

              pw.SizedBox(height: 10),

              pw.Text(
                "Declaration",
                style: pw.TextStyle(fontWeight: pw.FontWeight.bold),
              ),

              pw.Text(resume.declaration),

              pw.SizedBox(height: 20),

              pw.Row(
                mainAxisAlignment: pw.MainAxisAlignment.spaceBetween,

                children: [

                  pw.Text("Place: ${resume.place}"),

                  pw.Text("Date: ${resume.date}"),

                ],
              ),

            ],
          );

        },
      ),

    );

    await Printing.layoutPdf(
      onLayout: (PdfPageFormat format) async => pdf.save(),
    );
  }

}