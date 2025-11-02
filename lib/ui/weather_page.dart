import 'package:flutter/material.dart';
import '../services/api_weather_service.dart';
import '../models/weather_model.dart';

class WeatherPage extends StatefulWidget {
  const WeatherPage({Key? key}) : super(key: key);

  @override
  State<WeatherPage> createState() => _WeatherPageState();
}

class _WeatherPageState extends State<WeatherPage> {
  late Future<WeatherModel> weatherData;

  @override
  void initState() {
    super.initState();
    weatherData = ApiWeatherService().fetchWeather();

  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Cuaca Saat Ini")),
      body: FutureBuilder<WeatherModel>(
        future: weatherData,
        builder: (context, snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting) {
            return const Center(child: CircularProgressIndicator());
          } else if (snapshot.hasError) {
            return Center(child: Text('Error: ${snapshot.error}'));
          } else if (!snapshot.hasData) {
            return const Center(child: Text('Data cuaca tidak tersedia.'));
          } else {
            final weather = snapshot.data!;
            return Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text('Kota: ${weather.cityName}',
                      style: const TextStyle(fontSize: 20)),
                  Text('Suhu: ${weather.temperature}°C',
                      style: const TextStyle(fontSize: 18)),
                  Text('Deskripsi: ${weather.description}',
                      style: const TextStyle(fontSize: 16)),
                ],
              ),
            );
          }
        },
      ),
    );
  }
}
