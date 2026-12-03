import 'package:flutter/material.dart';
import 'package:petdating/core/app_texts.dart';

import 'widgets/onboarding_widget.dart';

class OnboardingScreen extends StatefulWidget {
  const new({super.key});

  @override
  State<OnboardingScreen> createState() => _OnboardingScreenState();
}

class _OnboardingScreenState extends State<OnboardingScreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.end,
              children: [
                TextButton(
                  onPressed: () => {print("onclick")},
                  child: AppTexts.light(text: "Skip"),
                ),
              ],
            ),
            OnboardingWidget(),
          ],
        ),
      ),
    );
  }
}
