import 'package:weather_app/features/weather/data/dto/weather_dto.dart';

import '../dto/location_dto.dart';

abstract class WeatherRemoteDataSource {
  Future<List<LocationDto>> searchCity(String city);

  Future<WeatherDto> getCurrentConditions({
    required String locationKey,
    required String cityName,
    required String description,
  });
}