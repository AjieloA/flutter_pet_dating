import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

import 'app_colors.dart';

class AppTexts {
  static Text light({required String text, TextAlign? align}) {
    return Text(
      textAlign: align,
      text,
      style: TextStyle(
        fontSize: 14.0,
        fontWeight: FontWeight.w300,
        color: AppColors.lightTextColor,
      ),
    );
  }

  static Text bold({required String text, TextAlign? align}) {
    return Text(
      textAlign: align,
      text,
      style: TextStyle(
        fontSize: 24.0,
        fontWeight: FontWeight.bold,
        color: Colors.white,
      ),
    );
  }
}
