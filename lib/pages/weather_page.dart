import 'package:flutter/material.dart';
import 'package:minimal_weather_app/services/weather_services.dart';
import 'package:minimal_weather_app/models/weather_model.dart';
import 'package:lottie/lottie.dart';

class WeatherPage extends StatefulWidget {
  const WeatherPage({Key? key}) : super(key: key);

  @override
  State<WeatherPage> createState() => _WeatherPageState();
}

class _WeatherPageState extends State<WeatherPage> {
  //api key
  final _weatherService = WeatherService('API_Key');
  Weather? _weather;

  // fetch weather
  _fetchWeather() async {
    String cityName = await _weatherService.getCurrentCity();
    try{
      final weather = await _weatherService.getWeather(cityName);
      setState(() {

        _weather = weather;
      });
    }catch(e){
      print(e);
    }

  }

  String getWeatherAnimation(String? mainCondition) {
      if(mainCondition == null) return 'assets/Weather-sunny.json';

      switch (mainCondition.toLowerCase()) {
        case 'clouds':
        case 'mist':
        case 'haze':
        case 'smoke':
        case 'dust':
        case 'fog':
          return 'assets/Weather-windy.json';
        case 'rain':
        case 'thunderstorm':
          return 'assets/Weather-storm.json';
        case 'drizzle':
        case 'shower rain':
          return 'assets/Weather-partly shower.json';
        case 'clear':
          return 'assets/Weather-sunny.json';
        default :
          return 'assets/Weather-sunny.json';
      }
  }

  @override
  void initState() {
    // TODO: implement initState
    super.initState();

    _fetchWeather();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey[800],
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            // city name
            Text(_weather?.cityName ?? "loading city.."),

            //animation
            Lottie.asset(getWeatherAnimation(_weather?.mainCondition)),

            // temperature
            Text('${_weather?.temperature.round()}°C'),
            Text(_weather!.mainCondition)
          ],
        ),
      ),

    );
  }
}