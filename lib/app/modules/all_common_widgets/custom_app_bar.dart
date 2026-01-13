import 'package:flink/app/data/app_colors.dart';
import 'package:flink/app/data/image_path.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'custom_bar_box.dart';

class CustomAppBar extends StatelessWidget implements PreferredSizeWidget {
  final String? titleText;
  final Widget? leading;
  final bool isLeadingButton;
  final List<Widget>? actions;

  const CustomAppBar({
    super.key,
    this.titleText,
    this.actions,
    this.leading,
    this.isLeadingButton = true,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.symmetric(horizontal: 5.w),
      child: AppBar(
        backgroundColor: AppColors.transparentColor,
        elevation: 0,
        scrolledUnderElevation: 0,
        surfaceTintColor: Colors.transparent,
        toolbarHeight: 35.h,
        leading: isLeadingButton
            ? leading ??
                  IconButton(
                    onPressed: () {
                      Get.back();
                    },
                    icon: Image.asset(ImagePath.arrowBack, height: 15.h),
                  )
            : null,
        title: titleText != null
            ? CustomBarBox(
           barText: titleText,
          borderRadius: 0,
          dotMargin: 8.w,
        )
            : null,
        centerTitle: true,
        actions: actions,
      ),
    );
  }

  @override
  Size get preferredSize => Size.fromHeight(32.h);
}
