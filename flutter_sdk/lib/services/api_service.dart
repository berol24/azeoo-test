import 'dart:convert';
import 'package:http/http.dart' as http;
import '../models/user_profile.dart';

class ApiService {
  static const _baseUrl = 'https://api.azeoo.dev/v1/users/me';
  static const _token =
      'api_474758da8532e795f63bc4e5e6beca7298379993f65bb861f2e8e13c352cc4dcebcc3b10961a5c369edb05fbc0b0053cf63df1c53d9ddd7e4e5d680beb514d20';

  Future<UserProfile> fetchUserProfile(int userId) async {
    final response = await http.get(
      Uri.parse(_baseUrl),
      headers: {
        'Accept-Language': 'fr-FR',
        'X-User-Id': userId.toString(),
        'Authorization': 'Bearer $_token',
      },
    );

    if (response.statusCode == 200) {
      final data = json.decode(response.body);
      return UserProfile.fromJson(data);
    } else {
      throw Exception('Erreur API: ${response.statusCode}');
    }
  }
}
