import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:project/Models/weather_model.dart';
import 'package:project/cubit/weather_cubit.dart';
import 'package:project/views/intial_screan.dart';
import 'package:project/views/search_page.dart';
import 'package:project/widgets/constant.dart';
import 'package:project/views/weather_info.dart';

// ignore: must_be_immutable
class HomePage extends StatelessWidget {
  bool isLoading = false;
  WeatherModel? weather;
  static String id = 'HomePage';

  HomePage({super.key});
  @override
  Widget build(BuildContext context) {
    return Scaffold(
        appBar: AppBar(
          actions: [
            IconButton(
                onPressed: () => Navigator.pushNamed(context, SearchPage.id),
                icon: const Icon(Icons.search))
          ],
          backgroundColor: Colors.cyan,
          title: const Text(
            'Weather App',
            style: TextStyle(color: Colors.white),
          ),
        ),
        body: BlocConsumer<WeatherCubit, WeatherState>(
            listener: (context, state) {
          if (state is WeatherFailure) {
            ShowSnackBar(context, state);
          }
        }, builder: (context, state) {
          if (state is WeatherLoading) {
            return const Center(
              child: CircularProgressIndicator(),
            );
          } else if (state is WeatherSuccesful) {
            return WeatherInfo(
              myModel: state.weatherModel,
            );
          } else {
            return InitialScrean();
          }
        }));
  }
}
