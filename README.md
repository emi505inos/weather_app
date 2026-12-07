# Weather App

A Flutter app for searching cities and viewing their current weather conditions.
Weather and city search data are provided by the AccuWeather API.

## Requirements

- Flutter SDK with Dart 3.11.0 or later
- An AccuWeather API key with access to the city search and current conditions
  endpoints

## Setup

1. Install the Flutter dependencies:

   ```shell
   flutter pub get
   ```

2. Create the local environment file:

   ```powershell
   Copy-Item .env.example .env
   ```

3. Set `API_KEY` in `.env` to your AccuWeather API key. Keep this file local;
   `.env` files are ignored by Git.

4. Run the app:

   ```shell
   flutter run
   ```

The app loads `.env` at startup. If the file or a valid API key is missing,
weather requests will not work.

## Using the app

- Tap the add button to search for a city.
- Select a search result to load its current conditions and add it to the list.
- Swipe a city card to remove it.

## Project structure

The weather feature follows a layered structure:

- `lib/features/weather/data/` contains the remote data source, DTOs, and
  repository implementation.
- `lib/features/weather/domain/` contains entities, repository contracts, and
  use cases.
- `lib/features/weather/presentation/` contains the Flutter UI and BLoC state
  management.
- `lib/core/` contains shared API, network, and error-handling code.
- `lib/injection/` registers dependencies with GetIt.

## Validation

Run the analyzer and tests with:

```shell
flutter analyze
flutter test
```

## Supported platforms

The repository includes Flutter runners for Android, iOS, web, Linux, macOS,
and Windows. Building each platform may require its platform-specific
development tools.
