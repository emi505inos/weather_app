import "package:equatable/equatable.dart";

class Location extends Equatable {
  final String cityName;
  final String countryName;
  final String key;

  const Location({
    required this.key,
    required this.cityName,
    required this.countryName,
    
  });

  @override
  List<Object?> get props => [
        cityName,
        countryName,
        key,
      ];
}