import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:travel_app/core/logic/helper_methods.dart';
import 'package:travel_app/models/category_model.dart';
import 'package:travel_app/view/screens/category_trips_screen.dart';
import '../widget/category_item.dart';

class CategoriesScreen extends StatelessWidget {
  const CategoriesScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: GridView.builder(
        padding: EdgeInsets.symmetric(horizontal: 16.w,vertical: 20.h),
        gridDelegate: SliverGridDelegateWithMaxCrossAxisExtent(
          maxCrossAxisExtent: 200,
          childAspectRatio: 7 / 9,
          crossAxisSpacing: 10.w,
          mainAxisSpacing: 10.h,
        ),
        itemCount: categoriesList.length,
        itemBuilder: (context, index) => GestureDetector(
          onTap: () {
            navigateTo(
              toPage: CategoryTripsScreen(
                 title: categoriesList[index].title,
                 categoryId: categoriesList[index].id,
              ),
            );
          },
          child: CategoryItem(
            imageUrl: categoriesList[index].imageUrl,
            title: categoriesList[index].title,
          ),
        ),
      ),
    );
  }
}
