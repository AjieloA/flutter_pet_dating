import 'package:flutter/material.dart';

import 'app_colors.dart';

class AppTexts {
  /// 创建使用 [AppColors.lightColor] 的浅色说明文字。
  static Text light({required String text, TextAlign? align}) {
    return Text(
      textAlign: align,
      text,
      style: TextStyle(
        fontSize: 14.0,
        fontWeight: FontWeight.w300,
        color: AppColors.lightColor,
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
