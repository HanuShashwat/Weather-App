import 'dart:convert';
import '../data_provider/weather_data_provider.dart';

class WeatherRepository {
  final WeatherDataProvider weatherDataProvider;
  WeatherRepository (this.weatherDataProvider);

  Future<Map<String, dynamic>>getCurrentWeather() async {
    try {
      String cityName = 'chapra';
      final weatherData = await weatherDataProvider.getCurrentWeather(
        cityName,
      );

      final data = jsonDecode(weatherData);

      if(data['cod'] != '200') {
        throw data['message'];
      } return data;

    } catch (e) {
      throw e.toString();
    }
  }
}