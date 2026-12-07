import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';
import 'package:weather_app/features/weather/domain/entities/location.dart';
import 'package:weather_app/features/weather/domain/entities/weather.dart';
import 'package:weather_app/features/weather/domain/usecases/get_current_conditions_usecase.dart';
import 'package:weather_app/features/weather/domain/usecases/search_city_usecase.dart';

part 'weather_event.dart';
part 'weather_state.dart';

class WeatherBloc extends Bloc<WeatherEvent, WeatherState> {
  final SearchCityUseCase searchCityUseCase;
  final GetCurrentConditionsUseCase getCurrentConditionsUseCase;
  final List<Weather> savedCities = [];
  int _searchRequestId = 0;

  WeatherBloc({
    required this.searchCityUseCase, 
    required this.getCurrentConditionsUseCase
    }) : super(WeatherInitial()) {
    on<SearchCityEvent>(_onSearchCity);
    on<AddCityEvent>(_onAddCity);
    on<RemoveCityEvent>(_onRemoveCity);
  }

  Future<void> _onSearchCity(
  SearchCityEvent event,
  Emitter<WeatherState> emit,
) async {
  final requestId = ++_searchRequestId;
  final city = event.city.trim();
  if (city.isEmpty) {
    emit(WeatherInitial());
    return;
  }

  emit(Weatherloading());
  try {
   final result = await searchCityUseCase(city);
   if (requestId != _searchRequestId) return;
   emit(SearchResultLoaded(result, city));
  } catch (e) {
    if (requestId == _searchRequestId) {
      emit(WeatherError(e.toString()));
    }
  }
}
Future<void> _onAddCity(
  AddCityEvent event,
  Emitter<WeatherState> emit,
) async {
  emit(Weatherloading());
  try {
    final weather = await getCurrentConditionsUseCase(
      locationKey: event.locationKey,
      cityName: event.cityName,
      description: event.description,
    );
    savedCities.add(weather);
    emit(CurrentWeatherLoaded(List.from(savedCities)));
  } catch (e) {
    emit(WeatherError(e.toString()));
  }
}

void _onRemoveCity(
  RemoveCityEvent event,
  Emitter<WeatherState> emit,
) {
  final cityIndex = savedCities.indexWhere(
    (city) => identical(city, event.weather),
  );
  if (cityIndex == -1) return;

  savedCities.removeAt(cityIndex);
  if (savedCities.isEmpty) {
    emit(WeatherInitial());
  } else {
    emit(CurrentWeatherLoaded(List.from(savedCities)));
  }
}
}
