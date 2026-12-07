import 'package:weather_app/features/weather/domain/entities/weather.dart';

class WeatherDto extends Weather{
  const WeatherDto({
    required super.cityName, 
    required super.description, 
    required super.weatherText, 
    required super.wheatherIcon,
    required super.temperature, 
    required super.observationTime
  });

  factory WeatherDto.fromJson({
    required Map<String, dynamic> json,
    required String cityName,
    required String description,
  }) {
    return WeatherDto(
      cityName: cityName,
      description: description,
      weatherText:  json['WeatherText'] ?? '',
      wheatherIcon: json['WeatherIcon'] ?? 0,
      temperature: (json['Temperature'] ? ['Metric'] ? ['Value'] ?? 0).toDouble(),
      observationTime: DateTime.tryParse(json['LocalObservationDateTime'],) ?? DateTime.now(),
    );
  }
}