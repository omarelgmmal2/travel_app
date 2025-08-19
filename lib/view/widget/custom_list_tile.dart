import 'package:flutter/material.dart';
import 'package:travel_app/core/utils/app_color.dart';
import 'package:travel_app/core/utils/text_style_theme.dart';

class CustomListTile extends StatelessWidget {
  final String title;
  final IconData icon;
  final VoidCallback onTap;

  const CustomListTile({
    super.key,
    required this.title,
    required this.icon,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return ListTile(
      leading: Icon(icon, size: 30, color: AppColor.blue),
      title: Text(
        title,
        style: TextStyleTheme.textStyle24Bold.copyWith(color: AppColor.black),
      ),
      onTap: onTap,
    );
  }
}
