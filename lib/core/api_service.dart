import 'dart:convert';
import 'package:http/http.dart' as http;
import '../services/token_services.dart';

class ApiService {
  static const String base_url = "https://cmsback.sampaarsh.cloud";

  Future<Map<String, dynamic>> login(String email, String password) async {
    final response = await http.post(
      Uri.parse('$base_url/auth/login'),
      headers: {"Content-Type": "application/json"},
      body: jsonEncode({"email": email, "password": password}),
    );

    return jsonDecode(response.body);
  }

  Future<dynamic> getRequest(String endpoint) async {
    String? token = await TokenServices.getToken();

    final response = await http.get(
      Uri.parse("$base_url/$endpoint"),
      headers: {"Authorization": "Bearer $token"},
    );
    return jsonDecode(response.body);
  }

  Future<dynamic> postRequest(String endpoint, Map data) async {
    String? token = await TokenServices.getToken();

    final response = await http.post(
      Uri.parse("$base_url/$endpoint"),
      headers: {
        "Content-Type": "application/json",
        "Authorization": "Bearer $token",
      },
      body: jsonEncode(data),
    );

    return jsonDecode(response.body);
  }
}
