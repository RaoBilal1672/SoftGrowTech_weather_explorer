import 'package:flutter/material.dart';
import '../models/weather_model.dart';

class WeatherCard extends StatelessWidget {
  final WeatherModel weather;

  const WeatherCard({super.key, required this.weather});

  static const Color accentBlue = Color(0xFF378ADD);
  static const Color textPrimary = Color(0xFF2C2C2A);
  static const Color textSecondary = Color(0xFF5F5E5A);
  static const Color textMuted = Color(0xFF888780);
  static const Color borderColor = Color(0xFFD9DEE4);

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(24),
      decoration: BoxDecoration(
        color: const Color(0xFFF7F9FB),
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: borderColor, width: 1),
      ),
      child: Column(
        children: [
          Text(
            '${weather.cityName}, ${weather.country}',
            style: const TextStyle(
              fontSize: 20,
              fontWeight: FontWeight.w600,
              color: textPrimary,
            ),
          ),
          const SizedBox(height: 4),
          Text(
            weather.localTime,
            style: const TextStyle(fontSize: 13, color: textMuted),
          ),
          const SizedBox(height: 18),

          Image.network(weather.iconUrl, width: 64, height: 64),

          Text(
            '${weather.temperature.round()}°C',
            style: const TextStyle(
              fontSize: 46,
              fontWeight: FontWeight.w600,
              color: textPrimary,
            ),
          ),
          Text(
            weather.condition,
            style: const TextStyle(fontSize: 15, color: textSecondary),
          ),

          const SizedBox(height: 20),
          Divider(color: borderColor, height: 1),
          const SizedBox(height: 16),

          Row(
            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
            children: [
              _buildStat(
                Icons.thermostat,
                'Feels like',
                '${weather.feelsLike.round()}°C',
              ),
              _buildStat(
                Icons.water_drop_outlined,
                'Humidity',
                '${weather.humidity}%',
              ),
              _buildStat(
                Icons.air,
                'Wind',
                '${weather.windSpeed.round()} km/h',
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildStat(IconData icon, String label, String value) {
    return Column(
      children: [
        Icon(icon, color: accentBlue, size: 20),
        const SizedBox(height: 6),
        Text(
          value,
          style: const TextStyle(
            color: textPrimary,
            fontWeight: FontWeight.w600,
            fontSize: 13,
          ),
        ),
        Text(label, style: const TextStyle(color: textMuted, fontSize: 11)),
      ],
    );
  }
}
