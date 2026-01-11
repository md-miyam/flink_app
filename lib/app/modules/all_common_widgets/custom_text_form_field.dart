import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../../data/app_colors.dart';
import '../../data/app_text_styles.dart';

class CustomTextFormField extends StatelessWidget {
  const CustomTextFormField({
    super.key,
    this.hintText,
    this.isObscure,
    this.controller,
    this.validator,
    this.keyboardType,
    this.cursorHeight,
  });

  final String? hintText;
  final bool? isObscure;
  final TextEditingController? controller;
  final String? Function(String?)? validator;
  final TextInputType? keyboardType;
  final double? cursorHeight;

  @override
  Widget build(BuildContext context) {
    return TextFormField(
      controller: controller,
      validator: validator,
      keyboardType: keyboardType,
      cursorHeight: cursorHeight ?? 20.h,
      style: AppTextStyles.medium14,
      cursorColor: AppColors.textFieldHinTextColor,
      obscureText: isObscure ?? false,
      decoration: InputDecoration(hintText: hintText ?? ''),
    );
  }
}
