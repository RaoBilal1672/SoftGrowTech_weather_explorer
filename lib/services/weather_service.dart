import 'dart:convert';
import 'package:http/http.dart' as http;
import '../models/weather_model.dart';

// Handles all the network calls to WeatherAPI.com
// Keeping this separate from the provider so the API logic
// stays isolated and easy to swap out later if needed.

class WeatherService {
  // Replace with your own free key from weatherapi.com
  static const String _apiKey = 'eeec2ca9851f4f3e84554055260208';
  static const String _baseUrl = 'https://api.weatherapi.com/v1';

  Future<WeatherModel> fetchCurrentWeather(String city) async {
    final url = Uri.parse('$_baseUrl/current.json?key=$_apiKey&q=$city&aqi=no');

    final response = await http.get(url);

    if (response.statusCode == 200) {
      final data = json.decode(response.body);
      return WeatherModel.fromJson(data);
    } else if (response.statusCode == 400) {
      throw Exception('City not found. Please check the spelling and try again.');
    } else if (response.statusCode == 401 || response.statusCode == 403) {
      throw Exception('Invalid API key. Please check your WeatherAPI.com key.');
    } else {
      throw Exception('Something went wrong (code ${response.statusCode}). Please try again later.');
    }
  }

  Future<List<ForecastDayModel>> fetchForecast(String city, {int days = 5}) async {
    final url = Uri.parse(
      '$_baseUrl/forecast.json?key=$_apiKey&q=$city&days=$days&aqi=no&alerts=no',
    );

    final response = await http.get(url);

    if (response.statusCode == 200) {
      final data = json.decode(response.body);
      final List forecastList = data['forecast']['forecastday'];

      return forecastList
          .map((day) => ForecastDayModel.fromJson(day))
          .toList();
    } else {
      throw Exception('Unable to fetch forecast right now.');
    }
  }
}