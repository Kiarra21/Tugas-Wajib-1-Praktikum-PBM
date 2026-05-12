import 'dart:convert';
import 'package:http/http.dart' as http;
import '../models/user_model.dart';
import '../utils/app_constants.dart';

class AuthService {
  Future<AuthResponseModel> login(String username, String password) async {
    final url = Uri.parse('${AppConstants.baseUrl}/api/auth/login');

    final response = await http.post(
      url,
      headers: {
        'Content-Type': 'application/json',
        'Accept': 'application/json',
      },
      body: jsonEncode({'username': username, 'password': password}),
    );

    final data = jsonDecode(response.body);

    if (response.statusCode == 200 && data['success'] == true) {
      return AuthResponseModel.fromJson(data);
    } else {
      throw Exception(data['message'] ?? 'Login gagal');
    }
  }
}
