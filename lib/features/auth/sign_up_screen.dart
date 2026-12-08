import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:petdating/core/app_colors.dart';

/// 展示注册页的基础布局和返回入口。
class SignUpScreen extends StatefulWidget {
  const new({super.key});

  @override
  State<SignUpScreen> createState() => _SignUpScreenState();
}

class _SignUpScreenState extends State<SignUpScreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      // 让注册页内容避开系统状态栏和底部手势区。
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16),
          child: Column(
            children: [
              // 顶部导航行提供返回按钮，回到打开注册页的页面。
              Row(
                children: [
                  IconButton(
                    style: IconButton.styleFrom(
                      backgroundColor: AppColors.darkGrey,
                      shape: CircleBorder(),
                    ),
                    onPressed: () => {Navigator.of(context).pop()},
                    icon: Icon(CupertinoIcons.back),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}
