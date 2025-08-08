import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:project/Models/weather_model.dart';
import 'package:project/cubit/weather_cubit.dart';

class WeatherInfo extends StatelessWidget {
  final WeatherModel myModel;

  WeatherInfo({required this.myModel});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<WeatherCubit, WeatherState>(
      builder: (context, state) {
        String? cityName = BlocProvider.of<WeatherCubit>(context).cityName;

        return Container(
          decoration: BoxDecoration(
            gradient: LinearGradient(
              begin: Alignment.topCenter,
              end: Alignment.bottomRight,
              colors: [
                myModel.getThemColor(),
                myModel.getThemColor()[200]!,
                myModel.getThemColor()[100]!,
              ],
            ),
          ),
          child: Column(
            children: [
              const Spacer(flex: 1),
              Text(
                cityName ?? '',
                style: const TextStyle(
                  color: Colors.white,
                  fontSize: 35,
                  fontWeight: FontWeight.bold,
                ),
              ),
              const Text(
                'update to: 12',
                style: TextStyle(color: Colors.white, fontSize: 30),
              ),
              const Spacer(flex: 1),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                children: [
                  Image.asset(
                    myModel.getImage(),
                    width: 40,
                    height: 40,
                  ),
                  Text(
                    '${myModel.temprature}',
                    style: const TextStyle(color: Colors.white, fontSize: 30),
                  ),
                  Column(
                    children: [
                      Text(
                        'maxtemp: ${myModel.maxTemp}',
                        style:
                            const TextStyle(color: Colors.white, fontSize: 20),
                      ),
                      Text(
                        'mintemp: ${myModel.minTemp}',
                        style:
                            const TextStyle(color: Colors.white, fontSize: 20),
                      ),
                    ],
                  ),
                ],
              ),
              const Spacer(),
              Text(
                myModel.state,
                style: const TextStyle(
                  color: Colors.white,
                  fontSize: 32,
                  fontWeight: FontWeight.normal,
                ),
              ),
              const Spacer(flex: 3),
            ],
          ),
        );
      },
    );
  }
}
