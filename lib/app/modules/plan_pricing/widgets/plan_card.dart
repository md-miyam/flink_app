import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import '../../../data/app_colors.dart';
import '../../../data/app_text_styles.dart';

class PlanCard extends StatelessWidget {
  const PlanCard({
    super.key,
    required this.planAmount,
    required this.planFacility,
    this.planCardColor,
  });

  final String planAmount;
  final List<String> planFacility;
  final Color? planCardColor;

  @override
  Widget build(BuildContext context) {
    return Container(
      height: Get.height * .30,
      width: Get.width * .70,
      padding: EdgeInsets.symmetric(vertical: 35.h, horizontal: 28.w),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(20.sp),
        border: Border.all(color: AppColors.whiteColor.withAlpha(50), width: 1),
        gradient: RadialGradient(
          center: Alignment(0, -1),
          radius: 1,
          colors: [
            planCardColor ?? AppColors.primaryColor,
            AppColors.backGroundColor,
          ],
          stops: [0.0, 1.0],
          tileMode: TileMode.clamp,
        ),
      ),
      child: SingleChildScrollView(
        physics: NeverScrollableScrollPhysics(),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            RichText(
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              text: TextSpan(
                children: [
                  TextSpan(text: "Tk $planAmount", style: AppTextStyles.bold30),
                  WidgetSpan(child: SizedBox(width: 8)),
                  TextSpan(text: "/mo", style: AppTextStyles.medium12),
                ],
              ),
            ),
            SizedBox(height: 25.h),
            for (var facility in planFacility) _buildFacility(text: facility),
            SizedBox(height: 20.h),
          ],
        ),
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
