import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'providers/weather_provider.dart';
import 'screens/home_screen.dart';

void main() {
  runApp(const WeatherExplorerApp());
}

class WeatherExplorerApp extends StatelessWidget {
  const WeatherExplorerApp({super.key});

  @override
  Widget build(BuildContext context) {
    return ChangeNotifierProvider(
      create: (_) => WeatherProvider(),
      child: MaterialApp(
        title: 'Weather Explorer',
        debugShowCheckedModeBanner: false,
        theme: ThemeData(
          primaryColor: const Color(0xFF378ADD),
          fontFamily: 'Roboto',
          scaffoldBackgroundColor: const Color(0xFFF0F4F8),
          colorScheme: ColorScheme.fromSeed(
            seedColor: const Color(0xFF378ADD),
            primary: const Color(0xFF378ADD),
            surface: Colors.white,
          ),
        ),
        home: const HomeScreen(),
      ),
    );
  }
}