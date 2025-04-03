import 'dart:convert';
import 'package:http/http.dart' as http;

class ApiService {
  final String baseUrl;

  ApiService({required this.baseUrl});

  Future<Map<String, dynamic>> getIn(String division, String timeRange) async {
    final response = await http.get(Uri.parse('$baseUrl/get_in?division=$division&timeRange=$timeRange'));
    return json.decode(response.body);
  }

  Future<Map<String, dynamic>> getOut(String division, String timeRange) async {
    final response = await http.get(Uri.parse('$baseUrl/get_out?division=$division&timeRange=$timeRange'));
    return json.decode(response.body);
  }

  Future<Map<String, dynamic>> getMovement(String division, String timeRange) async {
    final response = await http.get(Uri.parse('$baseUrl/get_movement?division=$division&timeRange=$timeRange'));
    return json.decode(response.body);
  }

  Future<bool> setResetCount(String division, String timeRange) async {
    final response = await http.post(Uri.parse('$baseUrl/set_reset_count'),
        body: {'division': division, 'timeRange': timeRange});
    return response.statusCode == 200;
  }
}
