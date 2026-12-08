import 'package:flutter/material.dart';
import 'package:petdating/core/app_assets.dart';
import 'package:petdating/core/app_texts.dart';
import 'package:petdating/features/auth/login_screen.dart';
import 'package:petdating/features/auth/sign_up_screen.dart';
import 'package:petdating/features/onboarding/widgets/onboarding_widget.dart';

/// 展示引导完成后的欢迎内容，并提供登录和注册入口。
class WelcomeScreen extends StatelessWidget {
  const new({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      // 让页面内容避开系统栏，并为两侧统一留出边距。
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16.0),
          child: Center(
            child: Column(
              children: [
                // 复用引导内容组件，将欢迎插图放在标题上方。
                OnboardingWidget(
                  title: "Welcome to Luppy!",
                  subTitle: "Luppy is the dog dating app that makes finding furry\nfriends fun and easy.",
                  imgPath: AppAssets.onboardingImage4,
                  imgIdx: 0,
                ),
                SizedBox(height: 120),
                // 渐变主按钮将登录页压入导航栈，支持返回欢迎页。
                InkWell(
                  onTap: () => {
                    Navigator.of(context).push(
                      MaterialPageRoute(
                        builder: (route) => const LoginScreen(),
                      ),
                    ),
                  },
                  borderRadius: BorderRadius.circular(15),
                  child: Container(
                    width: double.infinity,
                    padding: EdgeInsetsGeometry.symmetric(vertical: 16.0),
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(15.0),
                      gradient: LinearGradient(
                        colors: [Color(0xEEEF7D85), Color(0xEEE9525F)],
                      ),
                    ),
                    child: Center(child: AppTexts.bold(text: "Login")),
                  ),
                ),
                SizedBox(height: 20),
                // 描边按钮位于登录按钮下方，点击后打开注册页。
                InkWell(
                  onTap: () => {
                    Navigator.of(context).push(
                      MaterialPageRoute(
                        builder: (route) => const SignUpScreen(),
                      ),
                    ),
                  },
                  borderRadius: BorderRadius.circular(15),
                  child: Container(
                    width: double.infinity,
                    padding: EdgeInsetsGeometry.symmetric(vertical: 16.0),
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(15.0),
                      border: BoxBorder.all(color: Color(0xEEEF7D85)),
                    ),
                    child: Center(child: AppTexts.bold(text: "Sign Up")),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
