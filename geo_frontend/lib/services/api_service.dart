import 'dart:convert';
import 'package:http/http.dart' as http;

class ApiService {
  static const String baseUrl = "http://192.168.1.42:5000/api/auth";

  // Signup 
  static Future<Map<String, dynamic>> signup(
      String username, String email, String password) async {
    try {
      final response = await http.post(
        Uri.parse('$baseUrl/signup'),
        headers: {"Content-Type": "application/json"},
        body: jsonEncode({
          "username": username,
          "email": email,
          "password": password,
        }),
      );

      if (response.statusCode == 200) {
        return jsonDecode(response.body);
      } else {
        return {"message": "Server Error: ${response.statusCode}"};
      }
    } catch (e) {
      return {"message": "Exception: $e"};
    }
  }

  // Login 
  static Future<Map<String, dynamic>> login(String email, String password) async {
    try {
      final response = await http.post(
        Uri.parse('$baseUrl/login'),
        headers: {"Content-Type": "application/json"},
        body: jsonEncode({"email": email, "password": password}),
      );

      if (response.statusCode == 200) {
        return jsonDecode(response.body);
      } else {
        return {"message": "Server Error: ${response.statusCode}"};
      }
    } catch (e) {
      return {"message": "Exception: $e"};
    }
  }

  //  Logout 
  static Future<Map<String, dynamic>> logout(String token) async {
    try {
      final response = await http.post(
        Uri.parse('$baseUrl/logout'),
        headers: {
          "Content-Type": "application/json",
          "Authorization": "Bearer $token",
        },
      );

      if (response.statusCode == 200) {
        return jsonDecode(response.body);
      } else {
        return {"message": "Server Error: ${response.statusCode}"};
      }
    } catch (e) {
      return {"message": "Exception: $e"};
    }
  }

  //  Fetch Profile 
  static Future<Map<String, dynamic>> getProfile(String token) async {
    try {
      final response = await http.get(
        Uri.parse('$baseUrl/profile'), 
        headers: {
          "Content-Type": "application/json",
          "Authorization": "Bearer $token",
        },
      );

      if (response.statusCode == 200) {
        return jsonDecode(response.body); 
      } else {
        return {"message": "Server Error: ${response.statusCode}"};
      }
    } catch (e) {
      return {"message": "Exception: $e"};
    }
  }
}
