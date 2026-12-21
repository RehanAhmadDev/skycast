# SkyCast

[![Flutter tests](https://github.com/RehanAhmadDev/skycast/actions/workflows/flutter-tests.yml/badge.svg)](https://github.com/RehanAhmadDev/skycast/actions/workflows/flutter-tests.yml)

**Weather forecast** &nbsp; / &nbsp; Flutter · Riverpod · HTTP · Lottie

Search for a city, view current conditions and compare upcoming forecasts with animated weather visuals.

<img src="./docs/workflow.svg" width="640" alt="Selecting the noon forecast from three readings">

*Illustrated workflow with sample data.*

## Code walkthrough

**How does a multi-hour forecast become a short list?**

1. [Fetch conditions and forecasts](lib/data/weather_service.dart)
2. [Filter entries by the 12:00:00 timestamp](lib/data/weather_model.dart)
3. [Display forecast cards](lib/presentation/home_screen.dart)

## Run locally

Use a Flutter SDK with Dart 3.11 or a compatible later 3.x release. Connect an Android device or start an emulator. Live requests require internet access and an OpenWeather API key. Create a local JSON file **outside the repository** with one field, `{"OPENWEATHER_API_KEY":"YOUR_LOCAL_KEY"}`. Use its path below. Build-time values can be extracted from a distributed app. For production, route requests through a backend. The model test runs without a key.

```sh
git clone https://github.com/RehanAhmadDev/skycast.git
cd skycast
flutter pub get
flutter run --dart-define-from-file=../skycast.local.json
```

## Verification

The forecast test supplies morning, noon and afternoon readings. Only the noon reading should remain. The filter uses the API timestamp directly, without converting to the city’s local time.

[Read the test cases](test/widget_test.dart)

```sh
flutter test test/widget_test.dart
```

[More projects by Rehan Ahmad](https://github.com/RehanAhmadDev)
