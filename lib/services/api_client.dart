import 'dart:convert';
import 'package:http/http.dart' as http;
import '../models/attraction.dart';

class ApiClient {
  static const String baseUrl = 'https://your-api.com/api';
  final http.Client _client;

  ApiClient({http.Client? client}) : _client = client ?? http.Client();

  Future<http.Response> get(String path, {Map<String, String>? headers}) async {
    final url = Uri.parse('$baseUrl$path');
    return await _client.get(url, headers: headers);
  }

  Future<http.Response> post(String path, {Map<String, String>? headers, Object? body}) async {
    final url = Uri.parse('$baseUrl$path');
    return await _client.post(url, headers: headers, body: body);
  }

  // Получить достопримечательности через GeoNames Wikipedia API
  Future<List<Attraction>> fetchAttractions(String query, {int maxRows = 10, String username = 'muslima'}) async {
    final url = Uri.parse('https://api.geonames.org/wikipediaSearchJSON?q=$query&maxRows=$maxRows&username=$username');
    final response = await http.get(url);
    if (response.statusCode == 200) {
      final data = json.decode(response.body);
      final List articles = data['geonames'];
      return articles.map((json) => Attraction.fromJson(json)).toList();
    } else {
      throw Exception('Failed to load attractions');
    }
  }
}
