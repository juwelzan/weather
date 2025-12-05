// ignore_for_file: deprecated_member_use

import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:weather/controller/weather_controller/weather_controller.dart';
import 'package:weather/widgets/custom_container.dart';

class ViewTem extends StatelessWidget {
  ViewTem({super.key});
  final controller = Get.put<WeatherController>(WeatherController());

  @override
  Widget build(BuildContext context) {
    return CustomContainer(
      borderRadius: 20,
      width: double.infinity,
      child: Stack(
        children: [
          Center(
            child: Image.asset("assets/svg/CloudyNight.png", width: 200.sp),
          ),
          Positioned(
            left: 50.w,
            top: 20.h,
            child: Obx(() {
              return Text(
                controller.weatherData.value.temp.toString(),
                style: TextStyle(
                  fontSize: 78.sp,
                  fontWeight: FontWeight.w700,
                  color: Colors.white.withOpacity(0.7),
                ),
              );
            }),
          ),
        ],
      ),
    );
  }
}
