import 'package:flutter/cupertino.dart';
import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:petdating/core/app_colors.dart';
import 'package:petdating/core/app_texts.dart';
import 'package:petdating/features/auth/login_screen.dart';

/// 展示注册页的基础布局和返回入口。
class SignUpScreen extends StatefulWidget {
  const new({super.key});

  @override
  State<SignUpScreen> createState() => _SignUpScreenState();
}

class _SignUpScreenState extends State<SignUpScreen> {
  int _curPageIdx = 0;
  final TextEditingController _emailCtr = TextEditingController();
  @override
  Widget build(BuildContext context) {
    final List<Widget> _stepView = [
      _signUpStepOneWidget(),
      _signUpStepTwoWidget(),
      _signUpStepThreeWidget(),
    ];
    return Scaffold(
      // 让注册页内容避开系统状态栏和底部手势区。
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16),
          child: Column(
            children: [
              Row(
                spacing: 5,
                children: [
                  Expanded(
                    child: SizedBox(
                      height: 5,
                      child: Container(
                        decoration: BoxDecoration(
                          gradient: LinearGradient(
                            colors: [Color(0xEEEF7D85), Color(0xEEE9525F)],
                          ),
                          borderRadius: BorderRadius.circular(12),
                        ),
                      ),
                    ),
                  ),
                  Expanded(
                    child: SizedBox(
                      height: 5,
                      child: Container(
                        decoration: BoxDecoration(
                          gradient: LinearGradient(
                            colors: _curPageIdx >= 1
                                ? [Color(0xEEEF7D85), Color(0xEEE9525F)]
                                : [Colors.white, Colors.white],
                          ),
                          borderRadius: BorderRadius.circular(12),
                        ),
                      ),
                    ),
                  ),
                  Expanded(
                    child: SizedBox(
                      height: 5,
                      child: Container(
                        decoration: BoxDecoration(
                          gradient: LinearGradient(
                            colors: _curPageIdx == 2
                                ? [Color(0xEEEF7D85), Color(0xEEE9525F)]
                                : [Colors.white, Colors.white],
                          ),
                          borderRadius: BorderRadius.circular(12),
                        ),
                      ),
                    ),
                  ),
                ],
              ),
              SizedBox(height: 15),
              // 顶部导航行提供返回按钮，回到打开注册页的页面。
              Row(
                children: [
                  IconButton(
                    style: IconButton.styleFrom(
                      backgroundColor: AppColors.darkGrey,
                      shape: CircleBorder(),
                    ),
                    onPressed: () => {
                      if (_curPageIdx > 0)
                        {
                          setState(() {
                            _curPageIdx--;
                          }),
                        }
                      else
                        {Navigator.of(context).pop()},
                    },
                    icon: Icon(CupertinoIcons.back),
                  ),
                ],
              ),
              SizedBox(height: 20),
              _stepView[_curPageIdx],
              SizedBox(height: 20),

              AbsorbPointer(
                absorbing: _emailCtr.text.isEmpty,
                child: InkWell(
                  onTap: () => {
                    setState(() {
                      if (_curPageIdx < 2) _curPageIdx++;
                    }),
                  },
                  borderRadius: BorderRadius.circular(15),
                  child: Container(
                    padding: EdgeInsets.symmetric(vertical: 15),
                    // 用浅色或高亮渐变提示登录按钮的可用状态。
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(9),
                      gradient: LinearGradient(
                        colors: _emailCtr.text.isEmpty
                            ? [
                                Color.fromARGB(237, 229, 156, 161),
                                Color.fromARGB(237, 229, 156, 161),
                              ]
                            : [Color(0xEEEF7D85), Color(0xEEE9525F)],
                      ),
                    ),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [AppTexts.bold(text: "Continue")],
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _signUpStepOneWidget() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        AppTexts.bold(text: "Find you pawfect match"),

        AppTexts.light(
          text: "Join Luppy, the dog dating app that helps you find love for both you and your furry friend.",
        ),
        SizedBox(height: 30),
        AppTexts.light(text: "Email"),
        SizedBox(height: 5),
        TextFormField(
          controller: _emailCtr,
          onTapOutside: (event) => FocusScope.of(context).unfocus(),
          style: TextStyle(color: Colors.white),
          decoration: InputDecoration(
            filled: true,
            fillColor: AppColors.darkGrey,
            hint: AppTexts.light(text: "Enter your email address"),
            border: OutlineInputBorder(
              borderSide: BorderSide(color: AppColors.lightColor),
              borderRadius: BorderRadius.circular(9),
            ),
            focusedBorder: OutlineInputBorder(
              borderSide: BorderSide(color: Colors.white),
              borderRadius: BorderRadius.circular(9),
            ),
          ),
        ),
        SizedBox(height: 20),
        Center(
          child: Text.rich(
            TextSpan(
              style: TextStyle(color: Colors.white),
              children: [
                TextSpan(text: "Already have an account? "),
                TextSpan(
                  text: "Log in",
                  recognizer: TapGestureRecognizer()
                    ..onTap = () {
                      Navigator.of(context).push(
                        MaterialPageRoute(
                          builder: (builder) => const LoginScreen(),
                        ),
                      );
                    },
                ),
              ],
            ),
          ),
        ),
      ],
    );
  }

  Widget _signUpStepTwoWidget() {
    return Column();
  }

  Widget _signUpStepThreeWidget() {
    return Column();
  }
}
