part of 'weather_bloc.dart';

sealed class WeatherState extends Equatable {
  const WeatherState();
  
  @override
  List<Object> get props => [];
}

final class WeatherInitial extends WeatherState {}
final class Weatherloading extends WeatherState {}
final class SearchResultLoaded extends WeatherState {
  final List<Location> cities;
  final String query;

  const SearchResultLoaded(
    this.cities,
    this.query,
  );

  @override
  List<Object> get props => [cities, query];
}
class CurrentWeatherLoaded extends WeatherState {
  final List<Weather> cities;

  const CurrentWeatherLoaded(
    this.cities,
  );
  @override
  List<Object> get props => [cities];

}
class WeatherError extends WeatherState {
  final String message;

  const WeatherError(this.message);
  @override
  List<Object> get props => [message];
}