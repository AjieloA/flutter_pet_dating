import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:petdating/core/app_assets.dart';
import 'package:petdating/core/app_colors.dart';
import 'package:petdating/core/app_texts.dart';
import 'package:petdating/features/auth/sign_up_screen.dart';

/// 展示邮箱密码登录表单及第三方登录和注册入口。
class LoginScreen extends StatefulWidget {
  const new({super.key});
  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  // 焦点节点用于在邮箱和密码输入框之间切换键盘焦点。
  final FocusNode _emailFocusNode = FocusNode();
  final FocusNode _passwordFocusNode = FocusNode();
  // 输入控制器保存邮箱和密码文本，供登录按钮读取。
  final TextEditingController _emailController = TextEditingController();
  final TextEditingController _passwordController = TextEditingController();
  // 控制密码输入框是否显示明文。
  bool _showPass = false;
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      // 让表单避开系统栏，并为两侧统一留出边距。
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16.0),
          child: SizedBox(
            width: double.infinity,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // 顶部导航行将返回按钮放在表单左上角。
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
                SizedBox(height: 40),
                // 表单标题和说明介绍登录页的用途。
                AppTexts.bold(
                  text: "Back to pawsome matches",
                  align: TextAlign.left,
                ),
                AppTexts.light(
                  text: "Missed us? Log in to resume your furry love quest.",
                ),
                SizedBox(height: 30),
                AppTexts.light(text: "Email"),
                SizedBox(height: 5),
                TextFormField(
                  // 完成邮箱输入时，将焦点移到密码输入框。
                  focusNode: _emailFocusNode,
                  controller: _emailController,
                  onEditingComplete: () =>
                      FocusScope.of(context).requestFocus(_passwordFocusNode),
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
                AppTexts.light(text: "Password"),
                SizedBox(height: 5),
                TextFormField(
                  // 密码字段根据可见性状态决定是否遮挡输入。
                  focusNode: _passwordFocusNode,
                  controller: _passwordController,
                  obscureText: !_showPass,
                  onEditingComplete: () =>
                      FocusScope.of(context).requestFocus(),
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
                    // 输入框尾部的眼睛按钮切换密码明文显示。
                    suffixIcon: IconButton(
                      onPressed: () => {
                        setState(() {
                          _showPass = !_showPass;
                        }),
                      },
                      icon: Icon(
                        _showPass
                            ? CupertinoIcons.eye_slash
                            : CupertinoIcons.eye,
                      ),
                    ),
                  ),
                ),
                SizedBox(height: 20),
                Row(
                  mainAxisAlignment: MainAxisAlignment.end,
                  children: [
                    TextButton(
                      onPressed: () => {
                        // 预留找回密码入口。
                      },
                      child: AppTexts.light(text: "Forgot your password?"),
                    ),
                  ],
                ),
                SizedBox(height: 20),
                // 任一输入框为空时拦截登录按钮的点击。
                AbsorbPointer(
                  absorbing:
                      _emailController.text.isEmpty ||
                      _passwordController.text.isEmpty,
                  child: InkWell(
                    onTap: () => {
                      // 预留账号登录处理。
                    },
                    borderRadius: BorderRadius.circular(15),
                    child: Container(
                      padding: EdgeInsets.symmetric(vertical: 15),
                      // 用浅色或高亮渐变提示登录按钮的可用状态。
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(9),
                        gradient: LinearGradient(
                          colors:
                              _emailController.text.isEmpty ||
                                  _passwordController.text.isEmpty
                              ? [
                                  Color.fromARGB(237, 229, 156, 161),
                                  Color.fromARGB(237, 229, 156, 161),
                                ]
                              : [Color(0xEEEF7D85), Color(0xEEE9525F)],
                        ),
                      ),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [AppTexts.bold(text: "Login")],
                      ),
                    ),
                  ),
                ),
                SizedBox(height: 20),
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  // 分隔邮箱密码表单与下方的第三方登录入口。
                  children: [AppTexts.bold(text: "OR")],
                ),
                SizedBox(height: 20),
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  // 并排展示 Facebook、Apple 和 Google 的登录占位按钮。
                  spacing: 10,
                  children: [
                    _assetBtn(
                      imgPath: AppAssets.facebookIcon,
                      onPressed: () => {},
                    ),
                    _assetBtn(
                      imgPath: AppAssets.appleIcon,
                      onPressed: () => {},
                    ),
                    _assetBtn(
                      imgPath: AppAssets.googleIcon,
                      onPressed: () => {},
                    ),
                  ],
                ),
                SizedBox(height: 20),
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    TextButton(
                      // 注册入口将注册页压入导航栈，支持返回登录页。
                      onPressed: () => {
                        Navigator.of(context).push(
                          MaterialPageRoute(
                            builder: (context) => const SignUpScreen(),
                          ),
                        ),
                      },
                      child: AppTexts.light(text: "New To Luppy? Sign Up"),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

// 统一第三方登录入口的按钮边框和本地图标样式。
class _assetBtn extends StatelessWidget {
  const new({required this.imgPath, required this.onPressed});
  final String imgPath;
  final Function onPressed;
  @override
  Widget build(BuildContext context) {
    return IconButton(
      style: IconButton.styleFrom(
        backgroundColor: AppColors.darkGrey,
        side: BorderSide(color: Color(0xEEE9525F)),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadiusGeometry.circular(10),
        ),
      ),
      padding: EdgeInsets.all(15),
      onPressed: () => onPressed,
      icon: ImageIcon(AssetImage(imgPath), color: AppColors.lightColor),
    );
  }
}
