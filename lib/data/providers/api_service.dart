import 'dart:convert';
import 'package:http/http.dart' as http;
import '../../core/constants/api_constants.dart';

class ApiService {
  Future<dynamic> get(String endpoint, {Map<String, String>? params}) async {
    final uri = Uri.parse('${ApiConstants.baseUrl}$endpoint').replace(queryParameters: params);
    
    try {
      final response = await http.get(uri);
      if (response.statusCode == 200) {
        return json.decode(response.body);
      } else {
        throw Exception('Server error: ${response.statusCode}');
      }
    } catch (e) {
      throw Exception('Connection failed: $e');
    }
  }
}
