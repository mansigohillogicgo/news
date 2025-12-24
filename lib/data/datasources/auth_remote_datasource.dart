import 'dart:convert';
import 'package:http/http.dart' as http;

abstract class AuthRemoteDataSource {
  Future<String> login();
}

class AuthRemoteDataSourceImpl implements AuthRemoteDataSource {
  static const String _baseUrl = 'https://stageapp.gohealthcompass.com/api/v1';

  @override
  Future<String> login() async {
    final uri = Uri.parse('$_baseUrl/auth/login-by-email');

    // Assuming login requires email and password, but since not provided, use dummy or ask user
    final response = await http.post(
      uri,
      headers: {'Content-Type': 'application/json'},
      body: jsonEncode({
        'email': 'vishwa.logicgoinfotech@gmail.com',
        'password': 'vishwa@123',
      }),
    );

    if (response.statusCode == 200) {
      final data = jsonDecode(response.body);
      return data['token']; // Assuming the response has 'token'
    } else {
      throw Exception('Failed to login: ${response.statusCode}');
    }
  }
}
