// ignore_for_file: avoid_print, file_names

import 'dart:convert';

import 'package:weather/model/openweathermap_model.dart';
import 'package:http/http.dart' as http;

class OpenweathermapService {
  static String url(String lat, String log) =>
      "https://api.openweathermap.org/data/2.5/weather?lat=$lat&lon=$log&units=metric&appid=d7368690389f2e412020a22f6025aa12";

  static Future<OpenweathermapModel> isWeather(String lat, String log) async {
    try {
      final response = await http.get(Uri.parse(url(lat, log)));

      if (response.statusCode == 200) {
        var body = jsonDecode(response.body);
        return OpenweathermapModel.fromJson(body);
      } else {
        print("Failed to fetch weather. Status code: ${response.statusCode}");
        return OpenweathermapModel(
          temp: 0,
          humidity: 0,
          visibility: 0,
          windSpeed: 0,
          weather: "null",
        );
      }
    } catch (e) {
      print("Error fetching weather: $e");
      return OpenweathermapModel(
        temp: 0,
        humidity: 0,
        visibility: 0,
        windSpeed: 0,
        weather: "null",
      );
    }
  }
}
