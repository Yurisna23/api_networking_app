import 'dart:convert';
import 'package:http/http.dart' as http;
import '../models/weather_model.dart';

class ApiWeatherService {
  final String apiKey = '65458366b6f1eb255feea6ac2f5d5b1b';
  final String city = 'Jakarta';


  Future<WeatherModel> fetchWeather() async {
    final url =
        'https://api.openweathermap.org/data/2.5/weather?q=$city&appid=$apiKey&units=metric';

    final response = await http.get(Uri.parse(url));

    if (response.statusCode == 200) {
      final data = jsonDecode(response.body);
      return WeatherModel.fromJson(data);
    } else {
      throw Exception('Gagal mengambil data cuaca: ${response.statusCode}');
    }
  }
}
