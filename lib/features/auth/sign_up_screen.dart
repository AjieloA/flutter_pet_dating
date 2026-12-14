import 'package:flutter/cupertino.dart';
import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:petdating/core/app_colors.dart';
import 'package:petdating/core/app_texts.dart';
import 'package:petdating/features/auth/login_screen.dart';
import 'package:petdating/features/auth/widgets/date_picker_widget.dart';

/// 展示注册页的基础布局和返回入口。
class SignUpScreen extends StatefulWidget {
  const new({super.key});

  @override
  State<SignUpScreen> createState() => _SignUpScreenState();
}

class _SignUpScreenState extends State<SignUpScreen> {
  int _curPageIdx = 0;
  final TextEditingController _emailCtr = TextEditingController();
  final TextEditingController _nameCtr = TextEditingController();
  String petDob = "";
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
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        AppTexts.bold(text: "Tell us about your 🐶’ soulmate"),
        AppTexts.light(
          text: "Help us find the perfect match for your dog by\nproviding some information about them.",
        ),
        SizedBox(height: 30),
        AppTexts.light(text: "Pet's Name"),
        SizedBox(height: 5),
        TextField(
          controller: _nameCtr,
          style: TextStyle(color: Colors.white),
          onTapOutside: (event) => FocusScope.of(context).unfocus(),
          decoration: InputDecoration(
            filled: true,
            fillColor: AppColors.darkGrey,
            hintText: "Enter your pet's name",
            border: OutlineInputBorder(
              borderSide: BorderSide(color: AppColors.lightColor),
              borderRadius: BorderRadius.circular(15),
            ),
            focusedBorder: OutlineInputBorder(
              borderSide: BorderSide(color: Colors.white),
              borderRadius: BorderRadius.circular(15),
            ),
          ),
        ),
        SizedBox(height: 30),
        SizedBox(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              AppTexts.light(text: "Pet's Age"),
              SizedBox(height: 5),
              Container(
                decoration: BoxDecoration(
                  color: AppColors.darkGrey,
                  border: Border.all(color: AppColors.lightColor, width: 0.5),
                  borderRadius: BorderRadius.circular(15),
                ),
                child: ListTile(
                  onTap: () async {
                    // final selectdata = await showDatePicker(
                    //   context: context,
                    //   firstDate: DateTime(2010),
                    //   lastDate: DateTime(DateTime.now().year - 1),
                    // );
                    final DateTime? selectdata = await DatePickerWidget.show(
                      context: context,
                      initialDate: DateTime.now(), // 初始选中日期（默认今天）
                      firstDate: DateTime(2020, 1, 1), // 最小可选日期
                      lastDate: DateTime(2030, 12, 31), // 最大可选日期
                      title: 'Select Birthday', // 顶部可选标题（不传则隐藏）
                      confirmText: 'Confirm', // 确认按钮文字
                      cancelText: 'Cancel', // 取消按钮文字
                    );
                    if (selectdata != null) {
                      setState(() {
                        petDob = "${DateTime.now().year - selectdata.year}";
                      });
                    }
                  },
                  leading: AppTexts.light(
                    text: petDob.isEmpty ? "Select age" : petDob,
                  ),
                  trailing: Icon(Icons.keyboard_arrow_down_rounded),
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }

  Widget _signUpStepThreeWidget() {
    return Column();
  }
}
