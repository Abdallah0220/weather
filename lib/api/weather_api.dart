import 'dart:convert';
import 'package:http/http.dart' as http;

class WeatherApi {
  // No API key is stored in this file any more.
  //
  // Supply it at build time for local runs:
  //   flutter run --dart-define=OPENWEATHER_API_KEY=your_key
  //
  // Anything compiled into the app can be extracted from the APK, so published
  // builds should call a small server-side proxy that holds the key instead.
  static const String _apiKey = String.fromEnvironment('OPENWEATHER_API_KEY');
  static const String _baseUrl =
      'https://api.openweathermap.org/data/2.5/weather';

  static Future<Map<String, dynamic>> fetchWeather(String city) async {
    if (_apiKey.isEmpty) {
      throw StateError('OPENWEATHER_API_KEY is not set for this build');
    }
    final url = Uri.parse(
      '$_baseUrl?q=$city&appid=$_apiKey&units=metric&lang=ar',
    );

    final response = await http.get(url);

    if (response.statusCode == 200) {
      return jsonDecode(response.body);
    } else {
      throw Exception('Failed to load weather data');
    }
  }
}
