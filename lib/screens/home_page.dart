// ignore_for_file: sort_child_properties_last, deprecated_member_use, unrelated_type_equality_checks

import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import 'package:gap/gap.dart';
import 'package:get/get.dart';
import 'package:lottie/lottie.dart';
import 'package:weather/controller/internet_controller/internet_controller.dart';
import 'package:weather/controller/weather_controller/weather_controller.dart';

import 'package:weather/widgets/custom_container.dart';

import 'package:weather/widgets/view_tem.dart';

class HomePage extends StatelessWidget {
  HomePage({super.key});
  final intentController = Get.put<InternetController>(InternetController());
  final controller = Get.put<WeatherController>(WeatherController());

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.deepOrangeAccent,
      body: Container(
        height: double.infinity,
        width: double.infinity,
        decoration: BoxDecoration(
          gradient: LinearGradient(
            begin: AlignmentGeometry.topCenter,
            end: AlignmentGeometry.bottomCenter,
            colors: [Color(0xffa39bd6), Color(0xff352d7d)],
          ),
        ),
        child: SafeArea(
          child: Padding(
            padding: EdgeInsets.symmetric(horizontal: 10.w),
            child: Column(
              children: [
                SizedBox(
                  height: 30.h,
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      CustomContainer(
                        height: double.infinity,
                        width: 60.w,
                        child: Center(
                          child: Obx(() {
                            if (intentController.isOneline.value) {
                              return Lottie.asset(
                                "assets/lottie/Wifion.json",
                                width: 40.sp,
                              );
                            } else {
                              return Lottie.asset(
                                "assets/lottie/NoInternetConnection.json",
                                width: 80.sp,
                              );
                            }
                          }),
                        ),
                      ),

                      CustomContainer(height: double.infinity, width: 100),
                    ],
                  ),
                ),
                Gap(10.h),
                ViewTem(),
                Gap(10.h),
                CustomContainer(
                  width: double.infinity,
                  height: 100,
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                    crossAxisAlignment: CrossAxisAlignment.center,
                    children: [
                      Obx(() {
                        return Column(
                          children: [
                            Text("${controller.latitude.value}"),
                            Text("data"),
                          ],
                        );
                      }),
                      Column(children: [Text("data"), Text("data")]),
                      Column(children: [Text("data"), Text("data")]),
                      Column(children: [Text("data"), Text("data")]),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
