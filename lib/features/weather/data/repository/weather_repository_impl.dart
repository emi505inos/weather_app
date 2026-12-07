import 'package:weather_app/features/weather/domain/repository/weather_repository.dart';
import 'package:weather_app/features/weather/domain/entities/weather.dart';

import '../../domain/entities/location.dart' show Location;
import '../datasource/weather_remote_datasource.dart';

class WeatherRepositoryImpl implements WeatherRepository {
  final WeatherRemoteDataSource remoteDataSource;

  WeatherRepositoryImpl(
    this.remoteDataSource,
  );

  @override
  Future<List<Location>> searchCity(
    String city,
  ) async {
    final locationDtos =
        await remoteDataSource.searchCity(
      city,
    );

    return locationDtos.map(
      (dto) => Location(
        key: dto.key,
        cityName: dto.cityName,
        countryName: dto.countryName,
      ),
    ).toList();
  }

  @override
  Future<Weather> getCurrentConditions({
    required String locationKey, 
    required String cityName, 
    required String description
    }) async {
    return await remoteDataSource.getCurrentConditions(
      locationKey: locationKey, 
      cityName: cityName, 
      description: description
    );
  }
}