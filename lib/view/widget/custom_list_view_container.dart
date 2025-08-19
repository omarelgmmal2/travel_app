import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class CustomListViewContainer extends StatelessWidget {
  final Widget? child;
  const CustomListViewContainer({super.key,this.child});

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 200.h,
      padding: EdgeInsets.all(10.h),
      margin: EdgeInsets.only(right: 16.w,left: 16.w,bottom: 16.h,top: 10.h),
      decoration: BoxDecoration(
        color: Colors.white,
        border: Border.all(color: Colors.grey),
        borderRadius: BorderRadius.circular(10.r),
      ),
      child:  child
    );
  }
}
