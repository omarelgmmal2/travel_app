import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:travel_app/core/design/custom_app_bar.dart';
import 'package:travel_app/core/utils/app_color.dart';
import 'package:travel_app/core/utils/spacing.dart';
import 'package:travel_app/core/utils/text_style_theme.dart';
import 'package:travel_app/models/trip_model.dart';
import 'package:travel_app/view/widget/custom_list_view_container.dart';
import 'package:travel_app/view/widget/custom_text_trip_details.dart';

class TripDetailsScreen extends StatefulWidget {
  final String id;
  const TripDetailsScreen({super.key, required this.id,});

  @override
  State<TripDetailsScreen> createState() => _TripDetailsScreenState();
}

class _TripDetailsScreenState extends State<TripDetailsScreen> {

  bool isFavorite = false;

  @override
  Widget build(BuildContext context) {
    final selectedTrip = tripsList.firstWhere((trip) => trip.id == widget.id);
    return Scaffold(
      appBar: CustomAppBar(
        title: Text(
          selectedTrip.title,
          style: TextStyleTheme.textStyle20Medium,
        ),
      ),
      floatingActionButton: FloatingActionButton(
        backgroundColor: AppColor.amberAccent,
        child: Icon(
            isFavorite ? Icons.star : Icons.star_border,
          color: AppColor.black,
        ),
        onPressed: () {
          setState(() {
            isFavorite = !isFavorite;
          });
        },
      ),
      body: ListView(
        children: [
          CachedNetworkImage(
            imageUrl: selectedTrip.imageUrl,
            height: 300.h,
            width: double.infinity.w,
            fit: BoxFit.cover,
          ),
          verticalSpace(16),
          CustomTextTripDetails(text: "الأنشطة"),
          CustomListViewContainer(
            child: ListView.builder(
              itemCount: selectedTrip.activities.length,
              itemBuilder: (context, index) => Card(
                color: AppColor.white,
                elevation: 0.3,
                child: Padding(
                  padding: EdgeInsets.symmetric(
                    vertical: 5.h,
                    horizontal: 10.w,
                  ),
                  child: Text(selectedTrip.activities[index]),
                ),
              ),
            ),
          ),
          CustomTextTripDetails(text: "البرنامج اليومي"),
          CustomListViewContainer(
            child: ListView.builder(
              itemCount: selectedTrip.program.length,
              itemBuilder: (context, index) => Column(
                children: [
                  ListTile(
                    leading: CircleAvatar(
                      radius: 20.r,
                      backgroundColor: AppColor.amberAccent,
                      child: Text('يوم ${index + 1}'),
                    ),
                    title: Text(selectedTrip.program[index]),
                  ),
                  Divider(),
                ],
              ),
            ),
          ),
          verticalSpace(100),
        ],
      ),
    );
  }
}
