import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:travel_app/core/utils/app_color.dart';
import 'package:travel_app/core/utils/spacing.dart';
import 'package:travel_app/core/utils/text_style_theme.dart';
import 'package:travel_app/models/trip_model.dart';

class TripItem extends StatelessWidget {
  final String id;
  final String title;
  final String imageUrl;
  final int duration;
  final TripType tripType;
  final Season season;

  const TripItem({
    super.key,
    required this.id,
    required this.title,
    required this.imageUrl,
    required this.duration,
    required this.tripType,
    required this.season,
  });

  String get seasonText {
    switch (season) {
      case Season.winter:
        return 'شتاء';
        break;
      case Season.spring:
        return 'ربيع';
        break;
      case Season.summer:
        return 'صيف';
        break;
      case Season.autumn:
        return 'خريف';
        break;
      default:
        return 'غير معروف';
    }
  }

  String get tripTypeText {
    switch (tripType) {
      case TripType.exploration:
        return 'استكشاف';
        break;
      case TripType.recovery:
        return 'نقاهة';
        break;
      case TripType.activities:
        return 'انشطة';
        break;
      case TripType.therapy:
        return 'معالجة';
        break;
      default:
        return 'غير معروف';
    }
  }

  @override
  Widget build(BuildContext context) {
    return Card(
      color: AppColor.white,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(15.r)),
      elevation: 7,
      child: Column(
        children: [
          Stack(
            children: [
              ClipRRect(
                borderRadius: BorderRadius.only(
                  topLeft: Radius.circular(15.r),
                  topRight: Radius.circular(15.r),
                ),
                child: CachedNetworkImage(
                  imageUrl: imageUrl,
                  height: 250.h,
                  width: double.infinity,
                  fit: BoxFit.cover,
                ),
              ),
              Container(
                height: 250.h,
                alignment: Alignment.bottomRight,
                padding: EdgeInsets.symmetric(vertical: 10.h, horizontal: 20.w),
                decoration: BoxDecoration(
                  gradient: AppColor.gradient,
                ),
                child: Text(
                  title,
                  style: TextStyleTheme.textStyle25Medium,
                  overflow: TextOverflow.fade,
                ),
              ),
            ],
          ),
          Padding(
            padding: EdgeInsets.all(10.h),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceAround,
              children: [
                Row(
                  children: [
                    Icon(Icons.today, color: AppColor.yellow),
                    horizontalSpace(6),
                    Text('$duration يوم'),
                  ],
                ),
                Row(
                  children: [
                    Icon(Icons.wb_sunny, color: AppColor.yellow),
                    horizontalSpace(6),
                    Text(seasonText),
                  ],
                ),
                Row(
                  children: [
                    Icon(Icons.family_restroom, color: AppColor.yellow),
                    horizontalSpace(6),
                    Text(tripTypeText),
                  ],
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
