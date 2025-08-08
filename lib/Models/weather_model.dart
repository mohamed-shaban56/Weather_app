import 'package:flutter/material.dart';

class WeatherModel {
  final double temprature;
  final double maxTemp;
  final double minTemp;
  final String date;
  final String state;

  WeatherModel({
    required this.state,
    required this.date,
    required this.temprature,
    required this.maxTemp,
    required this.minTemp,
  });

  factory WeatherModel.fromjson(dynamic jsonData) {
    var baseSearch = jsonData['forecast']['forecastday'][0]['day'];
    return WeatherModel(
      state: baseSearch['condition']['text'],
      date: jsonData['forecast']['forecastday'][0]['date'],
      temprature: baseSearch['avgtemp_c'], // متوسط الحرارة
      maxTemp: baseSearch['maxtemp_c'],
      minTemp: baseSearch['mintemp_c'],
    );
  }

  String getImage() {
    if (state == 'Snow') {
      return 'images/snow.png';
    } else if (state == 'Heavy Rain') {
      return 'images/rainy.png';
    } else if (state == 'Heavy Cloud') {
      return 'images/cloudy.png';
    } else if (state == 'Thunderstorm') {
      return 'images/thunderstorm.png';
    } else if (state == 'Clear') {
      return 'images/clear.png';
    } else {
      return 'images/clear.png'; // صورة افتراضية في حال عدم المطابقة
    }
  }

  MaterialColor getThemColor() {
    if (state == 'Snow') {
      return Colors.cyan;
    } else if (state == 'Heavy Rain') {
      return Colors.blueGrey;
    } else if (state == 'Heavy Cloud') {
      return Colors.blue;
    } else if (state == 'Thunderstorm') {
      return Colors.orange;
    } else if (state == 'Clear') {
      return Colors.deepOrange;
    } else {
      return Colors.lightBlue; // صورة افتراضية في حال عدم المطابقة
    }
  }
}
