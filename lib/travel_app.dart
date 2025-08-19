import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:travel_app/view/bottom_nav_bar_view.dart';
import 'core/logic/helper_methods.dart';
import 'core/themes/theme_services.dart';
import 'core/utils/app_strings.dart';

class TravelApp extends StatelessWidget {
  const TravelApp({super.key});

  @override
  Widget build(BuildContext context) {
    return ScreenUtilInit(
      designSize: const Size(390, 844),
      minTextAdapt: true,
      splitScreenMode: true,
      builder: (context, child) => MaterialApp(
        builder: (context, child) => Directionality(
          textDirection: TextDirection.rtl, child: child!,
        ),
        navigatorKey: navigatorKey,
        title: AppStrings.appName,
        theme: ThemeServices().lightTheme,
        debugShowCheckedModeBanner: false,
        home: child,
      ),
      child: BottomNavBarView(),
    );
  }
}
