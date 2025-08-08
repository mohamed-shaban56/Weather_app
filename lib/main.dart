import 'package:device_preview/device_preview.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:project/cubit/weather_cubit.dart';
import 'package:project/views/Home_page.dart';
import 'package:project/views/search_page.dart';

void main() {
  runApp(DevicePreview(
    
    builder: (BuildContext context) =>WeatherApp(), ));
}

// ignore: must_be_immutable
class WeatherApp extends StatelessWidget {
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => WeatherCubit(),
      child: MaterialApp(
        routes: {
        SearchPage.id: (context) => SearchPage(),
        HomePage.id: (context) => HomePage()
      }, debugShowCheckedModeBanner: false, initialRoute: HomePage.id),
    );
  }
}
