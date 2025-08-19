import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'app_color.dart';
import 'font_weight_helper.dart';

class TextStyleTheme {

  static TextStyle textStyle14Medium = TextStyle(
    fontSize: 14.sp,
    fontWeight: FontWeightHelper.medium,
    color: AppColor.black,
  );

  static TextStyle textStyle20Medium = TextStyle(
    fontSize: 20.sp,
    color: AppColor.white,
    fontWeight: FontWeightHelper.medium,
  );

  static TextStyle textStyle25Medium = TextStyle(
    fontSize: 25.sp,
    color: AppColor.white,
    fontWeight: FontWeightHelper.medium,
    fontFamily: "ElMessiri"
  );

  static TextStyle textStyle24Bold = TextStyle(
    fontSize: 24.sp,
    fontWeight: FontWeight.bold,
    color: AppColor.blue,
    fontFamily: "ElMessiri",
  );
}