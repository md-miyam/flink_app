import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import 'package:get/get.dart';
import 'package:pin_code_fields/pin_code_fields.dart';

import '../../../data/app_colors.dart';
import '../../../data/app_text_styles.dart';
import '../../all_common_widgets/auth_header_section.dart';
import '../../all_common_widgets/custom_app_bar.dart';
import '../../all_common_widgets/my_back_ground.dart';
import '../controllers/verify_otp_controller.dart';

class VerifyOtpView extends GetView<VerifyOtpController> {
  const VerifyOtpView({super.key});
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
              children: [
                SizedBox(
                  height: 50.h,
                ),
                // App logo & welcome back
                AuthHeaderSection(
                  title: "Check your inbox",
                  subTitle: "We sent We sent a temporary a 6-digit",
                  userEmail: 'hello@gmail.com',
                ),
                // Log In Form
                Column(
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: [
                    PinCodeTextField(
                      appContext: context,
                      length: 6,
                      backgroundColor: AppColors.transparentColor,
                      // controller: otpTEController,
                      cursorHeight: 20.h,
                      autoDisposeControllers: false,
                      keyboardType: TextInputType.number,
                      textStyle: AppTextStyles.semiBold16,
                      cursorColor: AppColors.whiteColor,
                      enableActiveFill: true,
                      pinTheme: PinTheme(
                        fieldHeight: 40.h,
                        fieldWidth: 30.w,
                        inactiveColor: AppColors.whiteColor,
                        selectedColor: AppColors.primaryColor,
                        activeColor: AppColors.whiteColor,
                        activeFillColor: AppColors.transparentColor,
                        selectedFillColor: AppColors.transparentColor,
                        inactiveFillColor: AppColors.transparentColor,
                        borderWidth: 1,
                        shape: PinCodeFieldShape.box,
                        borderRadius: BorderRadius.circular(0),

                      ),
                      // onChanged: (value) => controller.otp.value = value,
                      // onCompleted: (value) => _verifyOtp(context, email, flow, value),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
