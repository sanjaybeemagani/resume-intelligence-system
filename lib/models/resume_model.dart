class ResumeModel {
  String name;
  String email;
  String phone;
  String address;

  String objective;
  String declaration;
  String place;
  String date;
  String academics;

  List<String> skills;
  List<String> projects;
  List<String> achievements;

  // ignore: prefer_typing_uninitialized_variables
  var education;

  String experience;

  ResumeModel({
    required this.name,
    required this.email,
    required this.phone,
    required this.address,
    required this.objective,
    required this.declaration,
    required this.place,
    required this.date,
    required this.skills,
    required this.projects,
    required this.achievements,
    required this.academics,
    required this.experience,
  });
}
