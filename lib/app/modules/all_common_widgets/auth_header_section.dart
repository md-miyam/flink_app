import 'package:flutter/cupertino.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../../data/app_colors.dart';
import '../../data/app_text_styles.dart';
import '../../data/image_path.dart';

class AuthHeaderSection extends StatelessWidget {
  const AuthHeaderSection({
    super.key,
    this.userEmail,
    this.title,
    this.subTitle,
  });

  final String? title;
  final String? subTitle;
  final String? userEmail;

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Column(
        children: [
          Image.asset(ImagePath.appLogo, height: 40.h),
          SizedBox(height: 18.h),

          if (title != null) Text(title!, style: AppTextStyles.bold24,textAlign: TextAlign.center,),

          if (subTitle != null) SizedBox(height: 4.h),

          if (subTitle != null)
            Text(
              subTitle!,
              style: AppTextStyles.medium14.copyWith(
                color: AppColors.whiteColor.withAlpha(175),
              ),
              maxLines: 2,
              overflow: TextOverflow.ellipsis,
              textAlign: TextAlign.center,
            ),
          if (userEmail != null)
            RichText(
              text: TextSpan(
                children: [
                  TextSpan(
                    text: "to ",
                    style: AppTextStyles.medium14.copyWith(
                      color: AppColors.whiteColor.withAlpha(175),
                    ),
                  ),
                  TextSpan(text: userEmail!, style: AppTextStyles.medium14),
                ],
              ),
            ),
        ],
      ),
    );
  }
}
