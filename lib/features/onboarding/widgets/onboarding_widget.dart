import 'package:flutter/material.dart';
import 'package:petdating/core/app_assets.dart';
import 'package:petdating/core/app_texts.dart';

class OnboardingWidget extends StatelessWidget {
  const new({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisSize: MainAxisSize.max,
      spacing: 10,
      children: [
        AppTexts.bold(text: "Welcome to Luppy !"),
        AppTexts.light(
          text: "With our easy-to-use app, you can browse profiles, send messages, and arrange meetups with other dog owners in your area.",
          align: TextAlign.center,
        ),
        Image.asset(AppAssets.onboardingImage1),
      ],
    );
  }
}
