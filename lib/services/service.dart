import 'dart:convert';
import 'package:http/http.dart' as http;
import '../constants/constants.dart';

class LinkCheckerService {
  static Future<Map<String, dynamic>> scanUrl(String url) async {
    final response = await http.post(
      Uri.parse("${AppConstants.baseUrl}${AppConstants.scanEndpoint}"),
      headers: {
        "Content-Type": "application/json",
        "x-api-key": AppConstants.apiKey,
      },
      body: jsonEncode({
        "url": url,
        "user_id": "flutter_user"
      }),
    );

    if (response.statusCode == 200) {
      return jsonDecode(response.body);
    } else {
      throw Exception(response.body);
    }
  }
}