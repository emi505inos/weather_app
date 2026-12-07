import 'package:equatable/equatable.dart';

class Weather extends Equatable {
  final String cityName;
  final String description;
  final String weatherText;
  final int wheatherIcon;
  final double temperature;
  final DateTime observationTime;

  const Weather({
    required this.cityName, 
    required this.description, 
    required this.weatherText, 
    required this.wheatherIcon, 
    required this.temperature, 
    required this.observationTime
    });

  @override
  List<Object?> get props => [
    cityName,
    description,
    weatherText,
    wheatherIcon,
    temperature,
    observationTime,
  ];
}