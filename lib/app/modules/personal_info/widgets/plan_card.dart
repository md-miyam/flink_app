import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import '../../../data/app_colors.dart';
import '../../../data/app_text_styles.dart';

class PlanCard extends StatelessWidget {
  const PlanCard({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      height: Get.height * .30,
      width: Get.width * .70,
      padding: EdgeInsets.all(20.sp),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(20.sp),
        border: Border.all(color: AppColors.whiteColor.withAlpha(50), width: 1),
        gradient: RadialGradient(
          center: Alignment(0, -1),
          radius: 1,
          colors: [Color(0xFF412951), AppColors.backGroundColor],
          stops: [0.0, 1.0],
          tileMode: TileMode.clamp,
        ),
      ),
      child: Column(
        children: [
          Row(
            children: [
              Text("Tk 500", style: AppTextStyles.bold30),
              Text("/mo", style: AppTextStyles.medium12),
            ],
          ),
          SizedBox(height: 15.h),
          _buildFacility(text: "Everything Basic Plan with"),
          _buildFacility(text: "Custom Branding"),
          _buildFacility(text: "Priority Campaign Access"),
          _buildFacility(text: "Advanced Analytics"),
        ],
      ),
    );
  }

  Row _buildFacility({required String text}) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Icon(
          Icons.done_rounded,
          size: 16.sp,
          color: AppColors.textFieldHinTextColor,
        ),
        SizedBox(width: 5.w),
        Expanded(
          child: Text(
            text,
            style: AppTextStyles.medium13.copyWith(
              color: AppColors.textFieldHinTextColor,
            ),
            maxLines: 2,
            overflow: TextOverflow.ellipsis,
          ),
        ),
      ],
    );
  }
}
