import 'package:flink/app/modules/all_common_widgets/custom_elevated_button.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import '../../../data/app_colors.dart';
import '../../../data/app_text_styles.dart';
import '../../../routes/app_pages.dart';
import '../../all_common_widgets/auth_header_section.dart';
import '../../all_common_widgets/custom_app_bar.dart';
import '../../all_common_widgets/my_back_ground.dart';
import '../../personal_info/widgets/plan_card.dart';
import '../controllers/plan_pricing_controller.dart';

class PlanPricingView extends GetView<PlanPricingController> {
  const PlanPricingView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      extendBodyBehindAppBar: true,
      // appBar
      appBar: CustomAppBar(titleText: "Pricing"),
      body: SingleChildScrollView(
        child: MyBackGround(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
            children: [
              // App logo & essential details
              AuthHeaderSection(
                title: "Choose Your Flink Plan",
                subTitle: "Select a plan that fits your\nnetworking style.",
              ),
              // info Form
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  PlanCard(),
                ],
              ),
              SizedBox(),
              Padding(
                padding: EdgeInsets.symmetric(horizontal: 30.h),
                child: CustomElevatedButton(title: "Continue with pro", onTap: () {
                  Get.toNamed(Routes.USER_CLAIM_LINK);
                }),
              ),
              // Skip now button
              TextButton(
                onPressed: () {},
                child: Text(
                  "Skip for now",
                  style: AppTextStyles.bold13.copyWith(
                    color: AppColors.whiteColor.withAlpha(170),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
