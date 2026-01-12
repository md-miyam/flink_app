import 'package:flink/app/data/app_colors.dart';
import 'package:flink/app/data/app_text_styles.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import '../../../routes/app_pages.dart';
import '../../all_common_widgets/auth_header_section.dart';
import '../../all_common_widgets/custom_app_bar.dart';
import '../../all_common_widgets/custom_elevated_button.dart';
import '../../all_common_widgets/custom_text_form_field.dart';
import '../../all_common_widgets/my_back_ground.dart';
import '../controllers/set_password_controller.dart';

class SetPasswordView extends GetView<SetPasswordController> {
  const SetPasswordView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      extendBodyBehindAppBar: true,
      // appBar
      appBar: CustomAppBar(titleText: "Password"),
      body: SingleChildScrollView(
        child: MyBackGround(
          child: Padding(
            padding: EdgeInsets.symmetric(horizontal: 30.w),
            child: Column(
              children: [
                SizedBox(height: 50.h),
                // App logo & Check inbox
                AuthHeaderSection(
                  title: "Set a Password",
                  subTitle: "You’ll need this to log in next time.",
                ),
                // Password Form, Password Hint , button
                Padding(
                  padding: EdgeInsets.symmetric(vertical: 30.h),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      CustomTextFormField(
                        hintText: "Password",
                        obscureText: true,
                      ),
                      SizedBox(height: 10.h),
                      CustomTextFormField(
                        hintText: "Confirm Password",
                        obscureText: true,
                      ),
                      // Password Hint
                      Padding(
                        padding: EdgeInsets.symmetric(vertical: 12.h),
                        child: Column(
                          children: [
                            _passwordHint(childText: "At least 10 characters",),
                            _passwordHint(
                              childText: "Contains a special character",
                            ),
                          ],
                        ),
                      ),
                      // Login button
                      CustomElevatedButton(
                        title: "Continue",
                        onTap: () {
                          Get.toNamed(Routes.PERSONAL_INFO);
                        },
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Row _passwordHint({required String childText}) {
    return Row(
      children: [
        Container(
          height: 4.h,
          width: 4.h,
          margin: EdgeInsets.only(right: 5.w),
          decoration: BoxDecoration(
            color: AppColors.whiteColor.withAlpha(175),
            shape: BoxShape.circle,
          ),
        ),
        Expanded(
          child: Text(
            childText,
            style: AppTextStyles.regular12.copyWith(
              color: AppColors.whiteColor.withAlpha(175),
            ),
            overflow: TextOverflow.ellipsis,
            maxLines: 1,
          ),
        ),
      ],
    );
  }
}
