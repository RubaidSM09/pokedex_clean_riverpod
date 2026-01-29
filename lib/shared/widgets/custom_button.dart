import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:pokedex_clean_riverpod/shared/theme/app_colors.dart';
import 'package:pokedex_clean_riverpod/shared/theme/custom_fonts.dart';

class CustomButton extends StatelessWidget {
  final void Function()? onTap;
  final Widget? buttonContent;
  final Color? buttonColor;

  const CustomButton({
    required this.onTap,
    this.buttonContent,
    this.buttonColor = AppColors.navyBlue,
    super.key
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: EdgeInsets.symmetric(
          horizontal: 8.w,
          vertical: 10.h,
        ),
        decoration: BoxDecoration(
          color: buttonColor,
          borderRadius: BorderRadius.circular(50.r),
        ),
        child: buttonContent,
      ),
    );
  }
}
