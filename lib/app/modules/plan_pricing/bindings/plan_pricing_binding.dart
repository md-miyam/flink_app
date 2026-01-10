import 'package:get/get.dart';

import '../controllers/plan_pricing_controller.dart';

class PlanPricingBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<PlanPricingController>(
      () => PlanPricingController(),
    );
  }
}
