import 'dart:convert';
import 'package:http/http.dart' as http;

import '../helper/session_helper.dart';
import '../services/api_service.dart';

class AuthRepository {
  Future<dynamic> login(String email, String password) async {
    final response = await http.post(
      Uri.parse("${ApiService.baseUrl}/login"),
      headers: {
        "Content-Type": "application/json",
      },
      body: jsonEncode({
        "email": email,
        "password": password,
      }),
    );

    print(response.body);

    final result = jsonDecode(response.body);

    if (result['status'] == true) {
      await SessionHelper.saveUserId(
        result['user']['id'].toString(),
      );
    }
    return result;
  }

  Future<dynamic> register(String name, String email, String password) async {
    final response = await http.post(
      Uri.parse("${ApiService.baseUrl}/register"),
      headers: {
        "Content-Type": "application/json",
      },
      body: jsonEncode({
        "name": name,
        "email": email,
        "password": password,
      }),
    );

    print(response.body);

    return jsonDecode(response.body);
  }

  Future<void> logout() async {
    await SessionHelper.clearSession();
  }
}