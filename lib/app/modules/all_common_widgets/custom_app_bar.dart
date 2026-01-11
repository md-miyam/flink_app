import 'package:flink/app/data/app_colors.dart';
import 'package:flink/app/data/image_path.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';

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
            ? Container(
                height: 26.h,
                decoration: BoxDecoration(
                  color: AppColors.whiteColor.withAlpha(15),
                ),
                child: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    _buildDot(),
                    Text(
                      titleText!,
                      style: TextStyle(
                        fontSize: 13.sp,
                        fontWeight: FontWeight.w500,
                        color: AppColors.whiteColor,
                        fontFamily: "DMMono",
                      ),
                    ),
                    _buildDot(),
                  ],
                ),
              )
            : null,
        centerTitle: true,
        actions: actions,
      ),
    );
  }

  Container _buildDot() {
    return Container(
      height: 6.h,
      width: 6.w,
      margin: EdgeInsets.symmetric(horizontal: 8.w),
      color: AppColors.primaryColor,
    );
  }

  @override
  Size get preferredSize => Size.fromHeight(32.h);
}
