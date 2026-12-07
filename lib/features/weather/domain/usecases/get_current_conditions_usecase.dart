import 'package:weather_app/features/weather/domain/entities/weather.dart';
import 'package:weather_app/features/weather/domain/repository/weather_repository.dart';

class GetCurrentConditionsUseCase {
  final WeatherRepository repository;

  GetCurrentConditionsUseCase(this.repository,);

  Future<Weather> call({
    required String locationKey,
    required String cityName,
    required String description,
  }) {
    return repository.getCurrentConditions(
      locationKey: locationKey, 
      cityName: cityName, 
      description: description
    );
  }
}