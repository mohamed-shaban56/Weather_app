import 'package:bloc/bloc.dart';
import 'package:project/Models/weather_model.dart';
import 'package:project/Services/weather_service.dart';

part 'weather_state.dart';

class WeatherCubit extends Cubit<WeatherState> {
  WeatherCubit() : super(WeatherInitial());
  String? cityName;
  fetchAllData({required String cityname}) async {
    emit(WeatherLoading());
    cityName = cityname;
    try {
      WeatherModel weather =
          await WeatherService().GetWeather(CityName: cityname);

      emit(WeatherSuccesful(weatherModel: weather));
    } on Exception catch (e) {
      emit(WeatherFailure(errorMessege: e.toString()));
    }
  }
}
