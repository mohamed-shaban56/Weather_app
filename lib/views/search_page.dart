import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:project/cubit/weather_cubit.dart';
import 'package:project/widgets/custom_text_fild.dart';

// ignore: must_be_immutable
class SearchPage extends StatelessWidget {
  static String id = 'SearchPage';

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.blue,
        title: const Text(
          'Know your weather by entering your city',
          style: TextStyle(color: Colors.white),
        ),
      ),
      body: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 16),
        child: Center(child: CustomTextFild(onsubmitted: (data) {
          String cityName = data;
          BlocProvider.of<WeatherCubit>(context)
              .fetchAllData(cityname: cityName);
          Navigator.pop(context);
        })),
      ),
    );
  }
}
