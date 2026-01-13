import 'package:flutter/material.dart';
import 'package:get/get.dart';

class PlanPricingController extends GetxController {
  // slider logic
  RxInt sliderCurrentPage = 0.obs;

  void onPageChanged(int v) {
    sliderCurrentPage.value = v;
  }

  // PLAN
  final List<Color> planCardColors = [
    Color(0xFF00371E),
    Color(0xFF412951),
    Color(0xFF25264B),
  ];
  final List<Color> planBarBoxColors = [
    Color(0xFF00D876),
    Color(0xFFEB89FF),
    Color(0xFF9CA1FF),
  ];

  // Plan data list
  final plans = [
    {
      "name": "Basic",
      "amount": "200",
      "facilities": [
        "Everything Basic Plan with",
        "Custom Branding",
        "Priority Campaign Access",
        "Advanced Analytics",
      ],
    },
    {
      "name": "Pro",
      "amount": "400",
      "facilities": [
        "Everything Basic Plan with",
        "Custom Branding",
        "Priority Campaign Access",
        "Advanced Analytics",
      ],
    },
    {
      "name": "Elite",
      "amount": "500",
      "facilities": [
        "Everything Basic Plan with",
        "Custom Branding",
        "Priority Campaign Access",
        "Advanced Analytics",
      ],
    },
  ];
}
