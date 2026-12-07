import 'package:dio/dio.dart';
import 'package:get_it/get_it.dart';
import 'package:weather_app/core/constants/api_constants.dart';
import 'package:weather_app/features/weather/domain/usecases/get_current_conditions_usecase.dart';
import 'package:weather_app/features/weather/presentation/bloc/weather_bloc.dart';

import '../features/weather/data/datasource/weather_remote_datasource.dart';
import '../features/weather/data/datasource/weather_remote_datasource_impl.dart';
import '../features/weather/domain/repository/weather_repository.dart';
import '../features/weather/data/repository/weather_repository_impl.dart';
import '../features/weather/domain/usecases/search_city_usecase.dart';

final sl = GetIt.instance;

Future<void> init() async {
  sl.registerLazySingleton(
    () => Dio(
      BaseOptions(
        baseUrl: ApiConstants.baseUrl,
        connectTimeout: const Duration(seconds: 15),
        receiveTimeout: const Duration(seconds: 15)
      )
    ),
  );
  sl.registerLazySingleton<WeatherRemoteDataSource>(
    () => WeatherRemoteDataSourceImpl(
      sl(),
    ),
  );
  sl.registerLazySingleton<WeatherRepository>(
    () => WeatherRepositoryImpl(
      sl(),
    ),
  );
  sl.registerLazySingleton(
    () => SearchCityUseCase(
      sl(),
    ),
  );
  sl.registerLazySingleton(
    () => GetCurrentConditionsUseCase(sl()),
  );
  sl.registerFactory(
  () => WeatherBloc(
    searchCityUseCase: sl(),
    getCurrentConditionsUseCase: sl(),
  ),
);
}