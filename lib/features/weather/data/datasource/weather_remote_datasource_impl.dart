import 'package:dio/dio.dart';
import 'package:weather_app/core/errors/errors_mapper.dart';
import 'package:weather_app/features/weather/data/dto/weather_dto.dart';

import '../../../../../core/constants/api_constants.dart';
import '../dto/location_dto.dart';
import 'weather_remote_datasource.dart';

class WeatherRemoteDataSourceImpl implements WeatherRemoteDataSource {
  final Dio _dio;

  WeatherRemoteDataSourceImpl(
  this._dio,
  );
  @override
  Future<List<LocationDto>>
    searchCity(
  String city,
) async {
  final response =
    await _dio.get(
    ApiConstants.citySearch,
    queryParameters: {
      'apikey': ApiConstants.apiKey,
      'q': city,
    },
  );

  final data =
    response.data as List<dynamic>;

  return data.map( (e) => LocationDto.fromJson(e,),).toList();
  }

  @override
  Future<WeatherDto> getCurrentConditions({
    required String locationKey, 
    required String cityName, 
    required String description
  }) async {
    try {
        final response = await _dio.get(
        '/currentconditions/v1/$locationKey',
        queryParameters: {
          'apikey': ApiConstants.apiKey,
          'details': true,
          'language': 'en-us'
        }
      );
      final data = response.data as List;
      return WeatherDto.fromJson(
        json: data.first, 
        cityName: cityName, 
        description: description
      );
    } on DioException catch (e) {
      
      throw ErrorsMapper.map(e);
    }
  } 
}