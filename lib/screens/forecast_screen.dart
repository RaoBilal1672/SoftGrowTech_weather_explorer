import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../providers/weather_provider.dart';
import '../widgets/forecast_tile.dart';

class ForecastScreen extends StatelessWidget {
  const ForecastScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final weatherProvider = context.watch<WeatherProvider>();
    final forecast = weatherProvider.forecast;
    final cityName = weatherProvider.currentWeather?.cityName ?? '';

    return Scaffold(
      backgroundColor: const Color(0xFFF0F4F8),
      appBar: AppBar(
        title: Text(
          '$cityName forecast',
          style: const TextStyle(color: Color(0xFF2C2C2A), fontWeight: FontWeight.w600),
        ),
        backgroundColor: Colors.white,
        foregroundColor: const Color(0xFF378ADD),
        elevation: 0,
        surfaceTintColor: Colors.transparent,
        shape: const Border(bottom: BorderSide(color: Color(0xFFD9DEE4), width: 1)),
      ),
      body: forecast.isEmpty
          ? const Center(child: Text('No forecast data available'))
          : ListView.builder(
        padding: const EdgeInsets.all(16),
        itemCount: forecast.length,
        itemBuilder: (context, index) {
          return ForecastTile(day: forecast[index]);
        },
      ),
    );
  }
}