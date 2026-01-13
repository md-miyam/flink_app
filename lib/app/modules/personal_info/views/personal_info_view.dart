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
import '../controllers/personal_info_controller.dart';

class PersonalInfoView extends GetView<PersonalInfoController> {
  const PersonalInfoView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      extendBodyBehindAppBar: true,
      // appBar
      appBar: CustomAppBar(titleText: "Personal info"),
      body: SingleChildScrollView(
        child: MyBackGround(
          child: Padding(
            padding: EdgeInsets.symmetric(horizontal: 30.w),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: [
                // App logo & essential details
                AuthHeaderSection(
                  title: "Essential details",
                  subTitle:
                      "To create your account, we’ll need the\nfollowing information:",
                ),
                // info Form
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    CustomTextFormField(
                      hintText: "First Name",
                      keyboardType: TextInputType.text,
                    ),
                    Padding(
                      padding: EdgeInsets.symmetric(vertical: 10.h),
                      child: CustomTextFormField(
                        hintText: "Last Name",
                        keyboardType: TextInputType.text,
                      ),
                    ),
                    CustomTextFormField(
                      hintText: "Phone number",
                      keyboardType: TextInputType.phone,
                    ),

                    // Date of birth
                    Padding(
                      padding: EdgeInsets.symmetric(vertical: 10.h),
                      child: Text(
                        "Date of birth",
                        style: AppTextStyles.medium14,
                      ),
                    ),
                    // Date of birth
                    DateOfBirthField(

                    ),

                    // button
                    Padding(
                      padding: EdgeInsets.symmetric(vertical: 10.h),
                      child: CustomElevatedButton(
                        title: "Continue",
                        onTap: () {
                          Get.toNamed(Routes.PLAN_PRICING);
                        },
                      ),
                    ),
                  ],
                ),
                SizedBox(),
                // Skip now button
                TextButton(
                  onPressed: () {},
                  child: Text(
                    "Skip for now",
                    style: AppTextStyles.bold13.copyWith(
                      color: AppColors.whiteColor.withAlpha(170),
                      overflow: TextOverflow.ellipsis,
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class DateOfBirthField extends StatelessWidget {
  const DateOfBirthField({super.key});

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Flexible(flex: 4, child: CustomTextFormField(hintText: "Month")),
        SizedBox(width: 10.w),
        Flexible(flex: 3, child: CustomTextFormField(hintText: "Day",keyboardType: TextInputType.number,)),
        SizedBox(width: 10.w),
        Flexible(flex: 3, child: CustomTextFormField(hintText: "Year",keyboardType: TextInputType.number,)),
      ],
    );
  }
}
