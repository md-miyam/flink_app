import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../../data/app_colors.dart';

class CustomBarBox extends StatelessWidget {
  const CustomBarBox({
    super.key,
    this.barText,
    this.borderRadius,
    this.dotColor,
    this.textColor,
    this.backGroundColor,
    this.dotMargin,
  });

  final String? barText;
  final Color? textColor;
  final Color? backGroundColor;
  final double? borderRadius;
  final Color? dotColor;
  final double? dotMargin;

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 26.h,
      decoration: BoxDecoration(
        color: backGroundColor ?? AppColors.whiteColor.withAlpha(15),
        borderRadius: BorderRadius.circular(borderRadius ?? 50),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          _buildDot(),
          Text(
            barText!,
            style: TextStyle(
              fontSize: 13.sp,
              fontWeight: FontWeight.w500,
              color: textColor ?? AppColors.whiteColor,
              fontFamily: "DMMono",
            ),
          ),
          _buildDot(),
        ],
      ),
    );
  }

  Container _buildDot() {
    return Container(
      height: 6.h,
      width: 6.w,
      margin: EdgeInsets.symmetric(horizontal: dotMargin ?? 12.w),
      color: dotColor ?? AppColors.primaryColor,
    );
  }
}
