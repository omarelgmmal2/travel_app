import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:travel_app/core/utils/app_color.dart';
import 'package:travel_app/core/utils/text_style_theme.dart';

class CategoryItem extends StatelessWidget {
  final String title;
  final String imageUrl;

  const CategoryItem({super.key, required this.title, required this.imageUrl});

  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        ClipRRect(
          borderRadius: BorderRadiusGeometry.circular(15.r),
          child: CachedNetworkImage(
            imageUrl: imageUrl,
            height: 250.h,
            fit: BoxFit.cover,
          ),
        ),
        Container(
          padding: EdgeInsets.all(10.h),
          alignment: AlignmentDirectional.center,
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(15.r),
            color: AppColor.black.withOpacity(0.4),
          ),
          child: Text(title, style: TextStyleTheme.textStyle25Medium),
        ),
      ],
    );
  }
}
