
import 'package:assignment_whatsup/core/color/app_colors.dart';
import 'package:flutter/material.dart';

abstract class AppStyle {
  static TextStyle font14BoldWhite = TextStyle(
      color : AppColors.white,
      fontSize: 14,
      fontWeight: FontWeight.bold
      );
  static TextStyle font16BoldWhite = TextStyle(
      color : AppColors.white,
      fontSize: 16,
      fontWeight: FontWeight.bold
  );
}