import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:pin_code_fields/pin_code_fields.dart';
import '../../../data/app_colors.dart';
import '../../../data/app_text_styles.dart';
import '../../../routes/app_pages.dart';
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
      appBar: CustomAppBar(titleText: "Verify"),
      body: SingleChildScrollView(
        child: MyBackGround(
          child: Padding(
            padding: EdgeInsets.symmetric(horizontal: 30.w),
            child: Column(
              children: [
                SizedBox(height: 50.h),
                // App logo & Check inbox
                AuthHeaderSection(
                  title: "Check your inbox",
                  subTitle: "We sent a temporary a 6-digit",
                  userEmail: 'hello@gmail.com',
                ),
                // OTP Form
                Column(
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: [
                    Padding(
                      padding: EdgeInsets.symmetric(vertical: 60.h),
                      child: PinCodeTextField(
                        // controller: ,
                        appContext: context,
                        length: 6,
                        autoFocus: true,
                        mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                        backgroundColor: AppColors.transparentColor,
                        cursorHeight: 20.h,
                        autoDisposeControllers: false,
                        keyboardType: TextInputType.number,
                        textStyle: AppTextStyles.semiBold16,
                        cursorColor: AppColors.whiteColor,
                        enableActiveFill: true,
                        pinTheme: PinTheme(
                          fieldHeight: 40.h,
                          fieldWidth: 25.w,
                          inactiveColor: AppColors.whiteColor,
                          selectedColor: AppColors.primaryColor,
                          activeColor: AppColors.whiteColor,
                          activeFillColor: AppColors.transparentColor,
                          selectedFillColor: AppColors.transparentColor,
                          inactiveFillColor: AppColors.transparentColor,
                          borderWidth: 1,
                          shape: PinCodeFieldShape.underline,
                          borderRadius: BorderRadius.circular(0),
                        ),
                        onCompleted: (v) {
                          if (v.length == 6) {
                            Get.toNamed(Routes.SET_PASSWORD);
                          }
                        },
                        // onChanged: (value) => controller.otp.value = value,
                        // onCompleted: (value) => _verifyOtp(context, email, flow, value),
                      ),
                    ),
                    // Resend timer
                    Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Text("Resend code in ", style: AppTextStyles.medium13),
                        Text("28", style: AppTextStyles.medium13),
                      ],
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
