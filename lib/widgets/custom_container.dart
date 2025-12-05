// ignore_for_file: sized_box_for_whitespace, deprecated_member_use

import 'dart:ui';

import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class CustomContainer extends StatelessWidget {
  final Widget? child;
  final double? borderRadius;
  final double? height;
  final double? width;
  const CustomContainer({
    super.key,
    this.child,
    this.borderRadius,
    this.height,
    this.width,
  });

  @override
  Widget build(BuildContext context) {
    return ClipRRect(
      borderRadius: BorderRadius.circular(borderRadius ?? 10.sp),
      child: Container(
        height: height ?? 200.h,
        width: width ?? 200.w,
        child: Stack(
          children: [
            BackdropFilter(
              filter: ImageFilter.blur(sigmaX: 20, sigmaY: 20),
              child: Container(),
            ),
            Container(
              width: double.infinity,
              height: double.infinity,
              decoration: BoxDecoration(
                border: Border.all(color: Colors.white.withOpacity(0.6)),
                gradient: LinearGradient(
                  begin: AlignmentGeometry.topLeft,
                  end: AlignmentGeometry.bottomRight,
                  colors: [
                    Colors.white.withOpacity(0.15),
                    Colors.white.withOpacity(0.3),
                  ],
                ),

                borderRadius: BorderRadius.circular(borderRadius ?? 10.sp),
              ),
              child: child,
            ),
          ],
        ),
      ),
    );
  }
}
