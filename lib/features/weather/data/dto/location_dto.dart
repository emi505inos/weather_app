import '../../domain/entities/location.dart';

class LocationDto extends Location {
  const LocationDto({
    required super.key,
    required super.cityName,
    required super.countryName,
  });

  factory LocationDto.fromJson(
    Map<String, dynamic> json,
  ) {
    return LocationDto(
      key: json['Key'] ?? '',
      cityName:
          json['LocalizedName'] ?? '',
      countryName:
          json['Country']
              ?['LocalizedName'] ??
          '',
    );
  }
}