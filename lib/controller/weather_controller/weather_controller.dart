// ignore_for_file: invalid_use_of_protected_member, avoid_print, deprecated_member_use, unnecessary_overrides

import 'dart:async';

import 'package:get/get.dart';
import 'package:weather/model/openweathermap_model.dart';
import 'package:weather/services/Openweathermap_service.dart';
import 'package:geolocator/geolocator.dart';

class WeatherController extends GetxController {
  StreamSubscription<Position>? prositionSream;
  RxDouble latitude = 0.0.obs;
  Rx<OpenweathermapModel> weatherData = OpenweathermapModel(
    temp: 00,
    humidity: 00,
    visibility: 00,
    windSpeed: 00,
    weather: 'null',
  ).obs;

  @override
  void onInit() {
    super.onInit();
    getLocation();
  }

  Future<void> getLocation() async {
    LocationPermission permission = await Geolocator.checkPermission();
    if (permission == LocationPermission.denied) {
      await Geolocator.requestPermission();
      if (permission == LocationPermission.denied) {
        print("woring");
        return;
      }
    }
    if (permission == LocationPermission.deniedForever) {
      print("object");
      return;
    }

    prositionSream?.cancel();
    prositionSream =
        Geolocator.getPositionStream(
          locationSettings: LocationSettings(
            accuracy: LocationAccuracy.bestForNavigation,
            distanceFilter: 1,
          ),
        ).listen((position) {
          print("${position.latitude}");
          latitude.value = position.latitude;
          fatchWeather(
            position.latitude.toString(),
            position.longitude.toString(),
          );
        });
  }

  Future<void> fatchWeather(String lat, String log) async {
    final data = await OpenweathermapService.isWeather(lat, log);
    weatherData.value = data;
  }

  @override
  void dispose() {
    super.dispose();
    prositionSream?.cancel();
  }

  @override
  void onClose() {
    prositionSream?.cancel();
    super.onClose();
  }
}
