import 'package:weather_app/features/weather/domain/entities/weather.dart';

import '../entities/location.dart';

abstract class WeatherRepository {
  Future<List<Location>> searchCity(
    String city,
  );
  Future<Weather> getCurrentConditions({
    required String locationKey,
    required String cityName,
    required String description,
  });
}
