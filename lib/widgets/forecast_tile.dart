import 'package:flutter/material.dart';
import '../models/weather_model.dart';

// A single row in the forecast list -- date, icon, condition,
// and the high/low temperature for that day.
// Uses the same light neutral + blue accent palette as the weather card.

class ForecastTile extends StatelessWidget {
  final ForecastDayModel day;

  const ForecastTile({super.key, required this.day});

  static const Color accentBlue = Color(0xFF378ADD);
  static const Color textPrimary = Color(0xFF2C2C2A);
  static const Color textSecondary = Color(0xFF5F5E5A);
  static const Color borderColor = Color(0xFFD9DEE4);

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.symmetric(vertical: 6),
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
      decoration: BoxDecoration(
        color: const Color(0xFFF7F9FB),
        borderRadius: BorderRadius.circular(14),
        border: Border.all(color: borderColor, width: 1),
      ),
      child: Row(
        children: [
          SizedBox(
            width: 90,
            child: Text(
              _formatDate(day.date),
              style: const TextStyle(fontWeight: FontWeight.w600, fontSize: 14, color: textPrimary),
            ),
          ),

          Image.network(day.iconUrl, width: 36, height: 36),
          const SizedBox(width: 8),

          Expanded(
            child: Text(
              day.condition,
              style: const TextStyle(color: textSecondary, fontSize: 13),
              overflow: TextOverflow.ellipsis,
            ),
          ),

          Row(
            children: [
              const Icon(Icons.umbrella_outlined, size: 14, color: accentBlue),
              const SizedBox(width: 2),
              Text(
                '${day.chanceOfRain}%',
                style: const TextStyle(fontSize: 12, color: textSecondary),
              ),
            ],
          ),
          const SizedBox(width: 12),

          Text(
            '${day.maxTemp.round()}° / ${day.minTemp.round()}°',
            style: const TextStyle(fontWeight: FontWeight.w600, fontSize: 14, color: textPrimary),
          ),
        ],
      ),
    );
  }

  String _formatDate(String dateStr) {
    final date = DateTime.parse(dateStr);
    const weekdays = ['Mon', 'Tue', 'Wed', 'Thu', 'Fri', 'Sat', 'Sun'];
    return weekdays[date.weekday - 1];
  }
}