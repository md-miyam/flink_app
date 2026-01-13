import 'package:carousel_slider/carousel_slider.dart';
import 'package:flink/app/modules/all_common_widgets/custom_elevated_button.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import '../../../data/app_colors.dart';
import '../../../data/app_text_styles.dart';
import '../../../routes/app_pages.dart';
import '../../all_common_widgets/auth_header_section.dart';
import '../../all_common_widgets/custom_app_bar.dart';
import '../../all_common_widgets/custom_bar_box.dart';
import '../../all_common_widgets/my_back_ground.dart';
import '../controllers/plan_pricing_controller.dart';
import '../widgets/carousel_indicator.dart';
import '../widgets/plan_card.dart';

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
              // PlanCard
              Obx(() {
                final index = controller.sliderCurrentPage.value;
                final color = controller.planBarBoxColors[index % controller.planCardColors.length];
                return CustomBarBox(
                  barText: "Flink (${controller.plans[index]["name"]})",
                  backGroundColor: color.withAlpha(45),
                  textColor: color,
                  dotColor: color.withAlpha(100),
                );
              }),
              // Card
              CarouselSlider(
                items: List.generate(controller.plans.length, (index) {
                  final plan = controller.plans[index];
                  final color = controller
                      .planCardColors[index % controller.planCardColors.length];
                  return PlanCard(
                    planAmount: plan["amount"] as String,
                    planCardColor: color,
                    planFacility: plan["facilities"] as List<String>,
                  );
                }),
                options: CarouselOptions(
                  aspectRatio: 1 / .70,
                  autoPlay: true,
                  onPageChanged: (v, _) {
                    controller.onPageChanged(v);
                  },
                ),
              ),
              Obx(
                () => CarouselIndicator(
                  currentPage: controller.sliderCurrentPage.value,
                  itemCount: controller.plans.length,
                ),
              ),
              Padding(
                padding: EdgeInsets.symmetric(horizontal: 30.h),
                child: CustomElevatedButton(
                  title: "Continue with pro",
                  onTap: () {
                    Get.toNamed(Routes.USER_CLAIM_LINK);
                  },
                ),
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
