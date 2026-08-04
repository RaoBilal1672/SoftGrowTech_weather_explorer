// Model class that represents the current weather data
// coming back from WeatherAPI.com

class WeatherModel {
  final String cityName;
  final String country;
  final double temperature;
  final double feelsLike;
  final String condition;
  final String iconUrl;
  final int humidity;
  final double windSpeed;
  final String localTime;

  WeatherModel({
    required this.cityName,
    required this.country,
    required this.temperature,
    required this.feelsLike,
    required this.condition,
    required this.iconUrl,
    required this.humidity,
    required this.windSpeed,
    required this.localTime,
  });

  factory WeatherModel.fromJson(Map<String, dynamic> json) {
    final location = json['location'];
    final current = json['current'];

    return WeatherModel(
      cityName: location['name'],
      country: location['country'],
      temperature: current['temp_c'].toDouble(),
      feelsLike: current['feelslike_c'].toDouble(),
      condition: current['condition']['text'],
      iconUrl: 'https:${current['condition']['icon']}',
      humidity: current['humidity'],
      windSpeed: current['wind_kph'].toDouble(),
      localTime: location['localtime'],
    );
  }
}

// Model class for a single forecast day
class ForecastDayModel {
  final String date;
  final double maxTemp;
  final double minTemp;
  final String condition;
  final String iconUrl;
  final int chanceOfRain;

  ForecastDayModel({
    required this.date,
    required this.maxTemp,
    required this.minTemp,
    required this.condition,
    required this.iconUrl,
    required this.chanceOfRain,
  });

  factory ForecastDayModel.fromJson(Map<String, dynamic> json) {
    final day = json['day'];

    return ForecastDayModel(
      date: json['date'],
      maxTemp: day['maxtemp_c'].toDouble(),
      minTemp: day['mintemp_c'].toDouble(),
      condition: day['condition']['text'],
      iconUrl: 'https:${day['condition']['icon']}',
      chanceOfRain: day['daily_chance_of_rain'],
    );
  }
}