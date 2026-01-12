import 'package:flink/app/modules/all_common_widgets/custom_text_form_field.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import '../../../data/app_colors.dart';
import '../../../data/app_text_styles.dart';
import '../../all_common_widgets/auth_header_section.dart';
import '../../all_common_widgets/custom_app_bar.dart';
import '../../all_common_widgets/custom_elevated_button.dart';
import '../../all_common_widgets/my_back_ground.dart';
import '../controllers/user_claim_link_controller.dart';

class UserClaimLinkView extends GetView<UserClaimLinkController> {
  const UserClaimLinkView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      extendBodyBehindAppBar: true,
      // appBar
      appBar: CustomAppBar(titleText: "Username"),
      body: SingleChildScrollView(
        child: MyBackGround(
          child: Padding(
            padding: EdgeInsets.symmetric(horizontal: 30.w),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: [
                // App logo & Claim your custom link
                AuthHeaderSection(
                  title: "Claim your custom link",
                  subTitle:
                      "Your unique link is waiting don’t miss\nthe good ones!",
                ),
                // Form,Grab,Skip button
                Column(
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: [
                    CustomTextFormField(
                      hintText: "flink.me/",
                      keyboardType: TextInputType.text,
                    ),
                    SizedBox(height: 20.h),
                    CustomElevatedButton(title: "Grab my link", onTap: () {}),
                    // Skip now button
                    Padding(
                      padding: EdgeInsets.symmetric(vertical: 45.h),
                      child: TextButton(
                        onPressed: () {},
                        child: Text(
                          "Skip for now",
                          style: AppTextStyles.bold13.copyWith(
                            color: AppColors.whiteColor.withAlpha(170),
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
                SizedBox(),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
