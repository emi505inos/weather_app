import '../repository/weather_repository.dart';
import '../entities/location.dart';

class SearchCityUseCase {
  final WeatherRepository repository;

  SearchCityUseCase(
    this.repository,
  );

  Future<List<Location>> call(
    String city,
  ) async {
    return await repository.searchCity(
      city,
    );
  }
}