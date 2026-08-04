# Weather Explorer

A Flutter mobile app that fetches and displays real-time weather data for any
city in the world, built as part of the SoftGrowTech Flutter Development
internship Final Project
## Overview

Weather Explorer lets a user search for any city and instantly see the
current weather conditions, along with a 5-day forecast on a separate
screen. The app is built with a clean, layered architecture.

## Features

- Search weather for any city worldwide
- Current conditions: temperature, feels-like, humidity, wind speed, and
  condition icon
- 5-day forecast screen with daily high/low and chance of rain
- Recent searches saved as quick-access chips
- Loading, empty, and error states handled gracefully
- Clean light-neutral UI with a blue accent theme

## Tech Stack

| Tool | Purpose |
|---|---|
| Flutter | Cross-platform UI framework |
| Provider | State management |
| http | REST API calls |
| WeatherAPI.com | Weather data source |

## Project Structure

```
weather_explorer/
├── lib/
│   ├── main.dart
│   ├── models/
│   │   └── weather_model.dart
│   ├── services/
│   │   └── weather_service.dart
│   ├── providers/
│   │   └── weather_provider.dart
│   ├── screens/
│   │   ├── home_screen.dart
│   │   └── forecast_screen.dart
│   └── widgets/
│       ├── weather_card.dart
│       └── forecast_tile.dart
├── pubspec.yaml
└── README.md


## Getting Started

1. Install dependencies
   
   flutter pub get
   
2. Add your free API key from [weatherapi.com](https://www.weatherapi.com/)
   into lib/services/weather_service.dart
   dart
   static const String _apiKey = 'YOUR_API_KEY_HERE';
   
3. Run the app
   
   flutter run
  

## API Used

[WeatherAPI.com](https://www.weatherapi.com/) — free tier, no credit card
required. Provides current weather and forecast data in JSON format.

## Repo link:
https://github.com/RaoBilal1672/SoftGrowTech_weather_explorer



## Author

Rao Bilal — Flutter Development Intern, SoftGrowTech

