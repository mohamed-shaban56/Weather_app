  import 'package:flutter/material.dart';
import 'package:project/cubit/weather_cubit.dart';

ScaffoldFeatureController<SnackBar, SnackBarClosedReason> ShowSnackBar(
      BuildContext context, WeatherFailure state) {
    return ScaffoldMessenger.of(context)
        .showSnackBar(SnackBar(content: Text(state.errorMessege)));
  }
