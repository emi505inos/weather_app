part of 'weather_bloc.dart';

sealed class WeatherEvent extends Equatable {
  const WeatherEvent();

  @override
  List<Object> get props => [];
}
class SearchCityEvent extends WeatherEvent {
  final String city;

  const SearchCityEvent(this.city);

  @override
  List<Object> get props => [city];
}
class AddCityEvent extends WeatherEvent{
  final String locationKey;
  final String cityName;
  final String description;

  const AddCityEvent({
    required this.cityName,
    required this.locationKey,
    required this.description,
  });

  @override
  List<Object> get props => [
    locationKey,
    cityName,
    description,
  ];
}

class RemoveCityEvent extends WeatherEvent {
  final Weather weather;

  const RemoveCityEvent(this.weather);

  @override
  List<Object> get props => [weather];
}