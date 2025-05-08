import 'dart:convert';
import 'package:http/http.dart' as http;

class WeatherApi {
  static const String _apiKey = '559a20829751e233e85a92bfa3eda175';
  static const String _baseUrl =
      'https://api.openweathermap.org/data/2.5/weather';

  static Future<Map<String, dynamic>> fetchWeather(String city) async {
    final url = Uri.parse(
      '$_baseUrl?q=$city&appid=$_apiKey&units=metric&lang=ar',
    );

    final response = await http.get(url);

    if (response.statusCode == 200) {
      return jsonDecode(response.body);
    } else {
      throw Exception('فشل تحميل بيانات الطقس');
    }
  }
}
