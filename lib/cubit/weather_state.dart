part of 'weather_cubit.dart';

abstract class WeatherState {}

final class WeatherInitial extends WeatherState {}

final class WeatherLoading extends WeatherState {}

final class WeatherSuccesful extends WeatherState {
  WeatherModel weatherModel;
  WeatherSuccesful({required this.weatherModel});
}

final class WeatherFailure extends WeatherState {
  final String errorMessege;

  WeatherFailure({required this.errorMessege});
}
