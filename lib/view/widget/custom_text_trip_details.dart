import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:travel_app/core/utils/text_style_theme.dart';

class CustomTextTripDetails extends StatelessWidget {
  final String text;
  const CustomTextTripDetails({super.key, required this.text});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.symmetric(horizontal: 16.w),
      child: Text(
        text,
        style: TextStyleTheme.textStyle24Bold,
      ),
    );
  }
}
