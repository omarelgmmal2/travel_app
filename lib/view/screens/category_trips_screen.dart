import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:travel_app/core/design/custom_app_bar.dart';
import 'package:travel_app/core/logic/helper_methods.dart';
import 'package:travel_app/core/utils/spacing.dart';
import 'package:travel_app/models/trip_model.dart';
import 'package:travel_app/view/screens/trip_details_screen.dart';
import 'package:travel_app/view/widget/trip_item.dart';
import '../../core/utils/text_style_theme.dart';

class CategoryTripsScreen extends StatelessWidget {
  final String title;
  final String categoryId;
  const CategoryTripsScreen({
    super.key,
    required this.title,
    required this.categoryId,
  });

  @override
  Widget build(BuildContext context) {
    final filteredTrips = tripsList.where((trip) {
      return trip.categories.contains(categoryId);
    },).toList();
    return Scaffold(
      appBar: CustomAppBar(
        title: Text(
          title,
          style: TextStyleTheme.textStyle20Medium,
        ),
      ),
      body: ListView.separated(
        padding: EdgeInsets.symmetric(horizontal: 16.w,vertical: 20.h),
          itemBuilder: (context, index) => GestureDetector(
            onTap: () {
              navigateTo(
                  toPage: TripDetailsScreen(
                    id: filteredTrips[index].id,
                  ),
              );
            },
            child: TripItem(
              title: filteredTrips[index].title,
              imageUrl: filteredTrips[index].imageUrl,
              id: filteredTrips[index].id,
              duration: filteredTrips[index].duration,
              season: filteredTrips[index].season,
              tripType: filteredTrips[index].tripType,
            ),
          ),
          separatorBuilder: (context, index) => verticalSpace(16),
          itemCount: filteredTrips.length,
      ),
    );
  }
}
