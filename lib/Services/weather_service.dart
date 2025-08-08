import 'package:project/Models/weather_model.dart';
import 'package:project/Services/Api.dart';

class WeatherService {
  String ApiKey = '1024ab6dc8524338815161959241804';
  String BaseUrl = 'http://api.weatherapi.com/v1';
  Future<WeatherModel> GetWeather({String? CityName}) async {
    Map<String, dynamic> jsonData = await Api().get(
        url: '$BaseUrl/forecast.json?key=$ApiKey&q=$CityName&days=1&days=3');
    WeatherModel weather = WeatherModel.fromjson(jsonData);
    return weather;
  }
}
