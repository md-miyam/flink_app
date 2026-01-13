import 'package:flink/app/data/app_colors.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class CarouselIndicator extends StatelessWidget {
  const CarouselIndicator({
    super.key,
    required this.currentPage,
    required this.itemCount,
  });

  final int currentPage;
  final int itemCount;

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        for (int i = 0; i < itemCount; i++)
          Container(
            height: 4.h,
            width: 12.w,
            margin: EdgeInsets.symmetric(horizontal: 6.w),
            decoration: BoxDecoration(
              color: i == currentPage
                  ? AppColors.primaryColor
                  : AppColors.whiteColor.withAlpha(50),
              borderRadius: BorderRadius.circular(50),
            ),
          ),
      ],
    );
  }
}
