import 'package:dio/dio.dart';
import 'package:weather_app/core/errors/api_exception.dart';

class ErrorsMapper {
  
  static ApiException map(
    DioException e,
  ) {
    switch(e.response?.statusCode) {
      case 400: return const ApiException(
        'Bad Request',
      );
      case 401: return const ApiException(
        'Invalid API Key',
      );
      case 403: return const ApiException(
        'Access Forbidden',
      );
      case 404: return const ApiException(
        'Location Not Found',
      );
      case 429: return const ApiException(
        'Too Many requests',
      );
      case 500: return const ApiException(
        'Internal Server Error',
      );
      default: return ApiException(
        e.message ?? 'Unexpected Error'
      );
    }
  }
}