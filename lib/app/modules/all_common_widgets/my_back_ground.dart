import 'package:flutter/cupertino.dart';
import 'package:get/get.dart';
import '../../data/app_colors.dart';

class MyBackGround extends StatelessWidget {
  final Widget? child;

  const MyBackGround({super.key, this.child});

  @override
  Widget build(BuildContext context) {
    return Container(
      height: Get.height,
      width: Get.width,
      decoration: BoxDecoration(
        gradient: RadialGradient(
          center: Alignment(0, -0.70),
          radius: 1,
          colors: [
            AppColors.myBackGroundPrimaryColor,
            AppColors.backGroundColor],
          stops: [0.0, 1.0],
          tileMode: TileMode.clamp,
        ),
      ),
      child: Padding(
        padding: EdgeInsets.only(top: MediaQuery.of(context).padding.top),
        child: child,
      ),
    );
  }
}
