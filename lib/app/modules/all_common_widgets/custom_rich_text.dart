import 'package:flutter/material.dart';
import '../../data/app_colors.dart';
import '../../data/app_text_styles.dart';

class CustomRichText extends StatelessWidget {
  final String firstText;
  final String secondText;
  final Color? firstTextColor;
  final Color? secondTextColor;
  final void Function()? onTap;
  final int? firstFlex;
  final int? secondFlex;
  final TextStyle? firstTextStyle;
  final TextStyle? secondTextStyle;

  const CustomRichText({
    super.key,
    required this.firstText,
    required this.secondText,
    this.firstTextColor,
    this.secondTextColor,
    this.onTap,
    this.firstFlex,
    this.secondFlex,
    this.firstTextStyle,
    this.secondTextStyle,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        Flexible(
          flex: firstFlex ?? 2,
          child: Text(
            firstText,
            style:
                firstTextStyle ??
                AppTextStyles.medium13.copyWith(
                  color: firstTextColor ?? AppColors.secondaryTextColor,
                ),
            overflow: TextOverflow.ellipsis,
            maxLines: 1,
          ),
        ),
        Flexible(
          flex: secondFlex ?? 1,
          child: InkWell(
            onTap: onTap,
            child: TextButton(
              onPressed: onTap,
              child: Text(
                secondText,
                style: AppTextStyles.medium13.copyWith(
                  color: secondTextColor ?? AppColors.primaryColor,
                  decoration: TextDecoration.underline,
                  decorationColor: AppColors.primaryColor,
                  decorationThickness: 2,
                  decorationStyle: TextDecorationStyle.solid,
                ),
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
              ),
            ),
          ),
        ),
      ],
    );
  }
}