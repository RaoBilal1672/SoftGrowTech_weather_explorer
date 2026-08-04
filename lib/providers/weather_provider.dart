import 'package:flutter/material.dart';
import '../models/weather_model.dart';
import '../services/weather_service.dart';

// This provider keeps track of the current weather, the forecast,
// loading state, and any errors -- and notifies the UI whenever
// something changes.

class WeatherProvider extends ChangeNotifier {
  final WeatherService _weatherService = WeatherService();

  WeatherModel? _currentWeather;
  List<ForecastDayModel> _forecast = [];
  List<String> _recentSearches = [];

  bool _isLoading = false;
  String? _errorMessage;

  WeatherModel? get currentWeather => _currentWeather;
  List<ForecastDayModel> get forecast => _forecast;
  List<String> get recentSearches => _recentSearches;
  bool get isLoading => _isLoading;
  String? get errorMessage => _errorMessage;

  Future<void> searchCity(String city) async {
    if (city.trim().isEmpty) return;

    _isLoading = true;
    _errorMessage = null;
    notifyListeners();

    try {
      final weather = await _weatherService.fetchCurrentWeather(city);
      final forecastData = await _weatherService.fetchForecast(city);

      _currentWeather = weather;
      _forecast = forecastData;

      _addToRecentSearches(city);
    } catch (e) {
      _errorMessage = e.toString().replaceAll('Exception: ', '');
      _currentWeather = null;
      _forecast = [];
    }

    _isLoading = false;
    notifyListeners();
  }

  void _addToRecentSearches(String city) {
    // avoid duplicate entries, keep most recent on top
    _recentSearches.remove(city);
    _recentSearches.insert(0, city);

    if (_recentSearches.length > 5) {
      _recentSearches = _recentSearches.sublist(0, 5);
    }
  }

  void clearError() {
    _errorMessage = null;
    notifyListeners();
  }
}