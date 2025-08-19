import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:travel_app/core/utils/app_color.dart';

class CustomAppBar extends StatelessWidget implements PreferredSizeWidget {
  final Widget? title;
  final List<Widget>? actions;
  final Widget? leading;
  final double? toolbarHeight;
  final bool automaticallyImplyLeading;
  final bool? centerTitle;
  final PreferredSizeWidget? bottom;

  const CustomAppBar({
    super.key,
    this.title,
    this.actions,
    this.leading,
    this.toolbarHeight = 60,
    this.automaticallyImplyLeading = true,
    this.centerTitle = false,
    this.bottom,
  });

  @override
  Widget build(BuildContext context) {
    return AppBar(
      backgroundColor: AppColor.blue,
      automaticallyImplyLeading: automaticallyImplyLeading,
      foregroundColor: AppColor.white,
      elevation: 0.0,
      bottom: bottom,
      centerTitle: centerTitle,
      toolbarHeight: toolbarHeight ?? 60.h,
      leading: leading,
      actions: actions,
      title: title,
    );
  }

  @override
  Size get preferredSize => Size.fromHeight(toolbarHeight ?? 60.h);
}
