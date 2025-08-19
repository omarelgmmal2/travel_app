import 'package:flutter/material.dart';

class AppColor {
  static Color black = Color(0xff000000);
  static Color white = Color(0xffFFFFFF);
  static Color darkGrey = Color(0xff939393);
  static Color grey = Color(0xffBEBEBE);
  static Color blue = Color(0xff1E8BF2);
  static Color yellow = Color(0xffFFC107).withOpacity(0.50);
  static Color amberAccent = Colors.amberAccent;
  static Gradient? gradient = LinearGradient(
    begin: Alignment.topCenter,
    end: Alignment.bottomCenter,
    colors: [
      Colors.black.withOpacity(0),
      Colors.black.withOpacity(0.8),
    ],
    stops: [0.6, 1],
  );
}