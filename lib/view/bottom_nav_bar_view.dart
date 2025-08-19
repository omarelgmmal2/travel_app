import 'package:flutter/material.dart';
import 'package:travel_app/core/design/custom_app_bar.dart';
import 'package:travel_app/core/utils/app_color.dart';
import 'package:travel_app/core/utils/text_style_theme.dart';
import 'package:travel_app/view/screens/categories_screen.dart';
import 'package:travel_app/view/screens/favourite_screen.dart';
import 'package:travel_app/view/widget/app_drawer.dart';

class BottomNavBarView extends StatefulWidget {
  const BottomNavBarView({super.key});

  @override
  State<BottomNavBarView> createState() => _BottomNavBarViewState();
}

class _BottomNavBarViewState extends State<BottomNavBarView> {

  int selectedScreenIndex = 0;
  List<String> titles = [
    'تصنيفات الرحلات',
    'الرحلات المفضلة',
  ];
  List<Widget> icon = [
    Icon(Icons.dashboard),
    Icon(Icons.star),
  ];
  List<Widget> screens = [
    CategoriesScreen(),
    FavouriteScreen(),
  ];


  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: CustomAppBar(
        title: Text(
          titles[selectedScreenIndex],
          style: TextStyleTheme.textStyle20Medium,
        ),
      ),
      drawer: AppDrawer(),
      body: screens[selectedScreenIndex],
      bottomNavigationBar: BottomNavigationBar(
        backgroundColor: AppColor.blue,
        selectedItemColor: AppColor.amberAccent,
        unselectedItemColor: Colors.white,
        currentIndex: selectedScreenIndex,
        onTap: (value) {
          setState(() {
            selectedScreenIndex = value;
          });
        },
        items: List.generate(
          screens.length,
              (index) => BottomNavigationBarItem(
            icon: icon[index],
            label: titles[index],
          ),
        ),
      ),
    );
  }
}
