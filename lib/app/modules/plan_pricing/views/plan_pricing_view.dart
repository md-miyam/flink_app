import 'package:flutter/material.dart';

import 'package:get/get.dart';

import '../controllers/plan_pricing_controller.dart';

class PlanPricingView extends GetView<PlanPricingController> {
  const PlanPricingView({super.key});
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('PlanPricingView'),
        centerTitle: true,
      ),
      body: const Center(
        child: Text(
          'PlanPricingView is working',
          style: TextStyle(fontSize: 20),
        ),
      ),
    );
  }
}
