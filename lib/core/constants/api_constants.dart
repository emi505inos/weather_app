import 'package:flutter_dotenv/flutter_dotenv.dart';

class ApiConstants {
  static String get apiKey => dotenv.env['API_KEY'] ?? '';
  static const String baseUrl = 'https://dataservice.accuweather.com';
  static const String citySearch = '/locations/v1/cities/search';
}