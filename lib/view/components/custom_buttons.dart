import 'package:nimbus_whether_app/utils/app_colors.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class CustomButtons extends StatelessWidget {
  final Color buttonColor;
  final Color buttonTextColor;
  final String buttonText;

  final void Function()? onButtonTap;
  const CustomButtons({
    super.key,
    required this.buttonColor,
    required this.buttonTextColor,
    required this.buttonText,
    this.onButtonTap,
  });

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onButtonTap,
      child: Container(
        padding: EdgeInsets.all(5.r),
        height: 50.h,
        width: double.infinity,
        decoration: BoxDecoration(
          border: Border.all(color: AppColors.grey),
          borderRadius: BorderRadius.circular(10.r),
          color: buttonColor,
        ),
        child: Align(
          alignment: AlignmentGeometry.center,
          child: Text(
            buttonText,
            style: TextStyle(
              color: buttonTextColor,
              fontSize: 19.sp,
              fontWeight: FontWeight(700),
            ),
          ),
        ),
      ),
    );
  }
}
