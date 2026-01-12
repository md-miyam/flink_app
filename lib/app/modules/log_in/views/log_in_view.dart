import 'package:flink/app/data/app_colors.dart';
import 'package:flink/app/data/app_text_styles.dart';
import 'package:flink/app/data/image_path.dart';
import 'package:flink/app/modules/all_common_widgets/custom_rich_text.dart';
import 'package:flink/app/modules/all_common_widgets/custom_text_button.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import '../../../routes/app_pages.dart';
import '../../all_common_widgets/auth_header_section.dart';
import '../../all_common_widgets/custom_app_bar.dart';
import '../../all_common_widgets/custom_elevated_button.dart';
import '../../all_common_widgets/custom_text_form_field.dart';
import '../../all_common_widgets/my_back_ground.dart';
import '../controllers/log_in_controller.dart';

class LogInView extends GetView<LogInController> {
  const LogInView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      extendBodyBehindAppBar: true,
      // appBar
      appBar: CustomAppBar(titleText: "Log in"),
      body: SingleChildScrollView(
        child: MyBackGround(
          child: Padding(
            padding: EdgeInsets.symmetric(horizontal: 30.w),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: [
                // App logo & welcome back
                AuthHeaderSection(
                  title: "Welcome back",
                  subTitle: "Log in to your Flink account",
                ),
                // Log In Form
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    CustomTextFormField(hintText: "Enter your email"),
                    SizedBox(height: 10.h),
                    CustomTextFormField(
                      hintText: "Password",
                      obscureText: true,
                    ),
                    Padding(
                      padding: EdgeInsets.symmetric(vertical: 15.h),
                      child: CustomTextButton(
                        text: "Forgot password?",
                        onTap: () {},
                      ),
                    ),

                    // Login button
                    CustomElevatedButton(
                      title: "Login your account",
                      onTap: () {},
                    ),
                  ],
                ),
                // LogInOptions google/apple/facebook
                LogInOptions(),
                SizedBox(),
                // Don't have account
                CustomRichText(
                  firstText: "Don't have an account?",
                  secondText: "Sign up",
                  onTap: () {
                    Get.toNamed(Routes.SIGN_UP);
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

// custom Log In Options
class LogInOptions extends StatelessWidget {
  const LogInOptions({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.center,
      children: [
        Text(
          "Or Login with",
          style: AppTextStyles.medium14.copyWith(
            color: AppColors.secondaryTextColor,
          ),
        ),
        SizedBox(height: 10.h),
        Row(
          spacing: 10.w,
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            loginOptionButton(imagePath: ImagePath.google, onTap: () {}),
            loginOptionButton(imagePath: ImagePath.apple, onTap: () {}),
            loginOptionButton(imagePath: ImagePath.facebook, onTap: () {}),
          ],
        ),
      ],
    );
  }

  SizedBox loginOptionButton({
    required VoidCallback onTap,
    required String imagePath,
  }) {
    return SizedBox(
      height: 47.h,
      width: 47.w,
      child: OutlinedButton(
        style: OutlinedButton.styleFrom(
          shape: const CircleBorder(),
          side: const BorderSide(
            width: 1,
            color: AppColors.outLineButtonBorderColor,
          ),
          padding: EdgeInsets.all(15.sp),
          minimumSize: Size.zero,
          tapTargetSize: MaterialTapTargetSize.shrinkWrap,
        ),
        onPressed: onTap,
        child: Image.asset(imagePath, height: 20.h, fit: BoxFit.contain),
      ),
    );
  }
}
