class WeatherIconMapper {
  static String map(
    int  iconCode,
  ) {
    switch (iconCode) {
      case 1:
      case 2:
      case 3:
        return 'assets/weather_icons/1.svg';
      case 4:
      case 5:
      case 6:
      case 7:
      case 8:
        return 'assets/weather_icons/7.svg';
      case 12:
      case 13:
      case 14:
      case 18:
        return 'assets/weather_icons/12.svg';
      case 15:
      case 16:
      case 17:
        return 'assets/weather_icons/18.svg';
      case 33:
      case 34:
      case 35:
      case 36:
      case 37:
      case 38:
        return 'assets/weather_icons/33.svg';
      
      default:
        return 'assets/weather_icons/1.svg';

    }
  }
}