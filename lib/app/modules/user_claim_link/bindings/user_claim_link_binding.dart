import 'package:get/get.dart';

import '../controllers/user_claim_link_controller.dart';

class UserClaimLinkBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<UserClaimLinkController>(
      () => UserClaimLinkController(),
    );
  }
}
