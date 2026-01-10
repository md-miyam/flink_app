import 'package:flink/app/data/app_colors.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../all_common_widgets/custom_app_bar.dart';
import '../controllers/log_in_controller.dart';

class LogInView extends GetView<LogInController> {
  const LogInView({super.key});
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: CustomAppBar(
        titleText: "Log in",
      ),




    );
  }
}
