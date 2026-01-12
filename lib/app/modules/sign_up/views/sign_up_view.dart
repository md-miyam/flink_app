import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import 'package:get/get.dart';

import '../../../data/app_colors.dart';
import '../../../data/app_text_styles.dart';
import '../../../data/image_path.dart';
import '../../../routes/app_pages.dart';
import '../../all_common_widgets/auth_header_section.dart';
import '../../all_common_widgets/custom_app_bar.dart';
import '../../all_common_widgets/custom_elevated_button.dart';
import '../../all_common_widgets/custom_rich_text.dart';
import '../../all_common_widgets/custom_text_button.dart';
import '../../all_common_widgets/custom_text_form_field.dart';
import '../../all_common_widgets/my_back_ground.dart';
import '../controllers/sign_up_controller.dart';

class SignUpView extends GetView<SignUpController> {
  const SignUpView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      extendBodyBehindAppBar: true,
      // appBar
      appBar: CustomAppBar(titleText: "Join Flink"),
      body: SingleChildScrollView(
        child: MyBackGround(
          child: Padding(
            padding: EdgeInsets.symmetric(horizontal: 30.w),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: [
                // App logo & crate account
                AuthHeaderSection(
                  title: "Crate your account",
                  subTitle: "Log in to your Flink account",
                ),
                // Register form
                Column(
                  children: [
                    CustomTextFormField(hintText: "Enter your email"),
                    SizedBox(height: 10.h),
                    // Login button
                    CustomElevatedButton(
                      title: "Continue",
                      onTap: () {
                        Get.toNamed(Routes.VERIFY_OTP);
                      },
                    ),
                    RegisterOptions(),
                  ],
                ),

                SizedBox(),
                CustomRichText(
                  firstText: "Already have an account?",
                  secondText: "Log in",
                  onTap: () {
                    Get.toNamed(Routes.LOG_IN);
                  },
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

// Custom Register Options
class RegisterOptions extends StatelessWidget {
  const RegisterOptions({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.center,
      children: [
        Padding(
          padding: EdgeInsets.symmetric(vertical: 12.h),
          child: Text(
            "Or register with",
            style: AppTextStyles.medium14.copyWith(
              color: AppColors.secondaryTextColor,
            ),
          ),
        ),
        Column(
          spacing: 10.h,
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            registerOptionButton(
              onTap: () {},
              imagePath: ImagePath.google,
              title: "Continue with Google",
            ),
            registerOptionButton(
              onTap: () {},
              imagePath: ImagePath.apple,
              title: "Continue with Apple",
            ),
            registerOptionButton(
              onTap: () {},
              imagePath: ImagePath.facebook,
              title: "Continue with Facebook",
            ),
          ],
        ),
      ],
    );
  }

  OutlinedButton registerOptionButton({
    required VoidCallback onTap,
    required String title,
    required String imagePath,
  }) {
    return OutlinedButton(
      onPressed: onTap,
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Image.asset(imagePath, height: 18.h),
          Text(title, maxLines: 1, overflow: TextOverflow.ellipsis),
          SizedBox(),
        ],
      ),
    );
  }
}
