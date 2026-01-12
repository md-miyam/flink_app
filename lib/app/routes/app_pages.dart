import 'package:get/get.dart';

import '../modules/home/bindings/home_binding.dart';
import '../modules/home/views/home_view.dart';
import '../modules/log_in/bindings/log_in_binding.dart';
import '../modules/log_in/views/log_in_view.dart';
import '../modules/personal_info/bindings/personal_info_binding.dart';
import '../modules/personal_info/views/personal_info_view.dart';
import '../modules/plan_pricing/bindings/plan_pricing_binding.dart';
import '../modules/plan_pricing/views/plan_pricing_view.dart';
import '../modules/set_password/bindings/set_password_binding.dart';
import '../modules/set_password/views/set_password_view.dart';
import '../modules/sign_up/bindings/sign_up_binding.dart';
import '../modules/sign_up/views/sign_up_view.dart';
import '../modules/user_claim_link/bindings/user_claim_link_binding.dart';
import '../modules/user_claim_link/views/user_claim_link_view.dart';
import '../modules/verify_otp/bindings/verify_otp_binding.dart';
import '../modules/verify_otp/views/verify_otp_view.dart';

part 'app_routes.dart';

class AppPages {
  AppPages._();

  static const INITIAL = Routes.LOG_IN;

  static final routes = [
    GetPage(
      name: _Paths.HOME,
      page: () => const HomeView(),
      binding: HomeBinding(),
    ),
    GetPage(
      name: _Paths.LOG_IN,
      page: () => const LogInView(),
      binding: LogInBinding(),
    ),
    GetPage(
      name: _Paths.SIGN_UP,
      page: () => const SignUpView(),
      binding: SignUpBinding(),
    ),
    GetPage(
      name: _Paths.VERIFY_OTP,
      page: () => const VerifyOtpView(),
      binding: VerifyOtpBinding(),
    ),
    GetPage(
      name: _Paths.PERSONAL_INFO,
      page: () => const PersonalInfoView(),
      binding: PersonalInfoBinding(),
    ),
    GetPage(
      name: _Paths.PLAN_PRICING,
      page: () => const PlanPricingView(),
      binding: PlanPricingBinding(),
    ),
    GetPage(
      name: _Paths.USER_CLAIM_LINK,
      page: () => const UserClaimLinkView(),
      binding: UserClaimLinkBinding(),
    ),
    GetPage(
      name: _Paths.SET_PASSWORD,
      page: () => const SetPasswordView(),
      binding: SetPasswordBinding(),
    ),
  ];
}
