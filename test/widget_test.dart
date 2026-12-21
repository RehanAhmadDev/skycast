import 'package:flutter_test/flutter_test.dart';
import 'package:skycast/data/weather_model.dart';

void main() {
  test('only noon readings are included in the forecast', () {
    final current = <String, dynamic>{
      'name': 'Rawalpindi',
      'main': {'temp': 21, 'humidity': 45},
      'wind': {'speed': 3},
      'weather': [{'description': 'clear sky', 'icon': '01d'}],
    };
    final weather = WeatherModel.fromJson(current, {
      'list': [
        for (final hour in ['09', '12', '15'])
          {...current, 'dt_txt': '2026-03-01 $hour:00:00'},
      ],
    });
    expect(weather.forecast, hasLength(1));
    expect(weather.forecast.single.date, DateTime(2026, 3, 1, 12));
    expect(weather.forecast.single.temp, 21.0);
    expect(weather.cityName, 'Rawalpindi');
  });
}
