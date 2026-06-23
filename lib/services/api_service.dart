import 'dart:convert';
import 'package:http/http.dart' as http;

import '../models/login_request.dart';
import '../models/login_response.dart';
import '../utils/api_constants.dart';

class ApiService {
  Future<LoginResponse?> login(LoginRequest request) async {
    try {
      final response = await http.post(
        Uri.parse(ApiConstants.login),
        headers: {
          "Content-Type": "application/json",
          "Accept": "application/json",
        },
        body: jsonEncode(request.toJson()),
      );

      print("Status Code: ${response.statusCode}");
      print("Body: ${response.body}");

      if (response.statusCode == 200) {
        return LoginResponse.fromJson(jsonDecode(response.body));
      }

      return null;
    } catch (e) {
      print("API Error: $e");
      rethrow;
    }
  }
}
