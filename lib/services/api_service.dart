import 'dart:convert';
import 'package:http/http.dart' as http;
import 'package:shared_preferences/shared_preferences.dart';

class ApiService {
  static const String baseUrl = 'http://localhost:3000';

  static Future<String> ping() async {
    final response = await http.get(Uri.parse('$baseUrl/'));
    return response.body;
  }

  static Future<Map<String, dynamic>> signup(String name, String email, String password) async {
    final response = await http.post(
      Uri.parse('$baseUrl/signup'),
      headers: {'Content-Type': 'application/json'},
      body: jsonEncode({'name': name, 'email': email, 'password': password}),
    );
    return jsonDecode(response.body);
  }

  static Future<Map<String, dynamic>> login(String email, String password) async {
    final response = await http.post(
      Uri.parse('$baseUrl/login'),
      headers: {'Content-Type': 'application/json'},
      body: jsonEncode({'email': email, 'password': password}),
    );
    final data = jsonDecode(response.body);

    if (response.statusCode == 200 && data['token'] != null) {
      await _saveToken(data['token']);
    }

    return data;
  }

  static Future<List<dynamic>> getRecommendations({String? budget, String? category}) async {
    final params = <String, String>{};
    if (budget != null) params['budget'] = budget;
    if (category != null) params['category'] = category;

    final uri = Uri.parse('$baseUrl/recommendations').replace(queryParameters: params);
    final response = await http.get(uri);
    return jsonDecode(response.body);
  }

  static Future<Map<String, dynamic>> addRecipient(String name, String age, String interests) async {
    final response = await http.post(
      Uri.parse('$baseUrl/recipients'),
      headers: {'Content-Type': 'application/json'},
      body: jsonEncode({'name': name, 'age': int.parse(age), 'interests': interests}),
    );
    return jsonDecode(response.body);
  }

  static Future<void> _saveToken(String token) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString('jwt_token', token);
  }

  static Future<String?> getToken() async {
    final prefs = await SharedPreferences.getInstance();
    return prefs.getString('jwt_token');
  }

  static Future<void> logout() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.remove('jwt_token');
  }

  static Future<Map<String, dynamic>> addOccasion(String name, String date, String? reminderDays) async {
    final token = await getToken();
    final response = await http.post(
      Uri.parse('$baseUrl/occasions'),
      headers: {
        'Content-Type': 'application/json',
        'Authorization': 'Bearer $token',
      },
      body: jsonEncode({'name': name, 'date': date, 'reminderDays': reminderDays}),
    );
    return jsonDecode(response.body);
  }

  static Future<List<dynamic>> getOccasions() async {
    final token = await getToken();
    final response = await http.get(
      Uri.parse('$baseUrl/occasions'),
      headers: {'Authorization': 'Bearer $token'},
    );
    return jsonDecode(response.body);
  }
}