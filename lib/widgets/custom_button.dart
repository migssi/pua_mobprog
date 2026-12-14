
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import 'custom_text.dart';

class CustomButton extends StatelessWidget {
  final String buttonType;
  final String buttonName;
  final Color fontColor;
  final Color outlineColor;
  final VoidCallback? onPressed;

  const CustomButton({
    super.key,
    this.buttonType = 'elevated',
    required this.buttonName,
    this.fontColor = Colors.black,
    this.outlineColor = Colors.black,
    this.onPressed,
  });

  @override
  Widget build(BuildContext context) {
    final Widget button;

    if (buttonType.toLowerCase() == 'outlined') {
      button = OutlinedButton(
        onPressed: onPressed,
        style: OutlinedButton.styleFrom(
          padding: EdgeInsets.symmetric(
            horizontal: 30.w,
            vertical: 10.h,
          ),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(10.r),
          ),
          side: BorderSide(color: outlineColor),
        ),
        child: CustomText(
          text: buttonName,
          fontSize: 12.sp,
          color: fontColor,
        ),
      );
    } else if (buttonType.toLowerCase() == 'text') {
      button = TextButton(
        onPressed: onPressed,
        child: CustomText(
          text: buttonName,
          fontSize: 12.sp,
          color: fontColor,
        ),
      );
    } else {
      button = ElevatedButton(
        onPressed: onPressed,
        style: ElevatedButton.styleFrom(
          padding: EdgeInsets.symmetric(
            horizontal: 30.w,
            vertical: 10.h,
          ),
          backgroundColor: outlineColor,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(10.r),
          ),
        ),
        child: CustomText(
          text: buttonName,
          fontSize: 12.sp,
          color: fontColor,
        ),
      );
    }

    return button;
  }
}
