import 'dart:convert';
import 'package:http/http.dart' as http;

class ApiService {

  static Future<String> predictRole(String skills) async {

    var url = Uri.parse("http://10.0.2.2:5000/predict");

    var request = http.MultipartRequest("POST", url);

    request.fields['skills'] = skills;

    var response = await request.send();

    var responseData = await response.stream.bytesToString();

    var jsonData = json.decode(responseData);

    return jsonData["Predicted Job Role"];
  }

}