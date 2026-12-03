import 'package:flutter/material.dart';
import 'package:flutter/widget_previews.dart';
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
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 16),
          child: LayoutBuilder(
            builder: (context, constraints) {
              // 内容较短时居中，超出可用高度时允许整体滚动。
              return SingleChildScrollView(
                child: ConstrainedBox(
                  constraints: BoxConstraints(minHeight: constraints.maxHeight),
                  child: Center(
                    child: ConstrainedBox(
                      constraints: const BoxConstraints(maxWidth: 480),
                      child: Column(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Row(
                            mainAxisAlignment: MainAxisAlignment.end,
                            children: [
                              TextButton(
                                onPressed: () => {print('onclick')},
                                child: AppTexts.light(text: 'Skip'),
                              ),
                            ],
                          ),
                          const OnboardingWidget(),
                        ],
                      ),
                    ),
                  ),
                ),
              );
            },
          ),
        ),
      ),
    );
  }
}

@Preview(name: 'Onboarding - small screen', size: Size(320, 568))
@Preview(
  name: 'Onboarding - large text',
  size: Size(320, 568),
  textScaleFactor: 2,
)
@Preview(name: 'Onboarding - tablet', size: Size(1024, 768))
Widget onboardingScreenPreview() =>
    MaterialApp(theme: ThemeData.dark(), home: const OnboardingScreen());
