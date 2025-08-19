import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:travel_app/core/logic/helper_methods.dart';
import 'package:travel_app/core/utils/app_color.dart';
import 'package:travel_app/core/utils/spacing.dart';
import 'package:travel_app/core/utils/text_style_theme.dart';
import 'package:travel_app/view/bottom_nav_bar_view.dart';
import 'package:travel_app/view/screens/filters_screen.dart';
import 'package:travel_app/view/widget/custom_list_tile.dart';

class AppDrawer extends StatelessWidget {
  const AppDrawer({super.key});

  @override
  Widget build(BuildContext context) {
    return Drawer(
      child: Column(
        children: [
          Container(
            height: 100.h,
            width: double.infinity.w,
            padding: EdgeInsets.only(top: 40.h),
            alignment: Alignment.center,
            color: AppColor.amberAccent,
            child: Text(
              'دليلك السياحي',
              style: TextStyleTheme.textStyle25Medium,
            ),
          ),
          verticalSpace(20),
          CustomListTile(
            title: 'الرحلات',
            icon:Icons.card_travel,
            onTap: () {
              navigateTo(toPage: BottomNavBarView(),isRemove: true);
            },
          ),
          CustomListTile(
            title: 'الفلترة',
            icon: Icons.filter_list,
            onTap:  () {
              navigateTo(
                  toPage: FiltersScreen(),
                  isRemove: true,
              );
            },
          ),
        ],
      ),
    );
  }
}
