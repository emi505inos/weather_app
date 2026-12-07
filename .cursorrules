# Weather App project guidance

- This is a Flutter/Dart app. Follow the existing Dart style and
  `analysis_options.yaml`; use `flutter analyze` and focused tests to validate
  Dart changes.
- Keep weather code in its existing layers under
  `lib/features/weather/{data,domain,presentation}`. Domain code must not depend
  on Flutter widgets, Dio, DTOs, or GetIt.
- Keep API transport in the data layer, use the existing repository and
  use-case boundaries, and register dependencies in `lib/injection/`.
- Manage presentation state through the existing `WeatherBloc` events and
  states. Preserve existing app behavior unless the task explicitly changes it.
- Read nearby code and tests before editing; make the smallest change that
  addresses the request and add focused tests for new behavior.
- Do not add credentials or edit local `.env` values into source control.
  `.env` is local configuration; use `.env.example` for non-secret setup
  guidance.
- Do not rewrite published Git history, force-push, or create commits unless
  the user explicitly asks. Use short, descriptive commit subjects when asked
  to create commits.
