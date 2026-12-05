import 'package:flutter/material.dart';
import 'package:flutter/widget_previews.dart';
import 'package:petdating/core/app_texts.dart';

import '../../core/app_assets.dart';
import '../../core/app_colors.dart';
import 'widgets/onboarding_widget.dart';

class OnboardingScreen extends StatefulWidget {
  const new({super.key});

  @override
  State<OnboardingScreen> createState() => _OnboardingScreenState();
}

class _OnboardingScreenState extends State<OnboardingScreen> {
  // 保留现有颜色及 EE 透明度，进度环和渐变起点共用主色。
  static const _primaryColor = Color(0xEEE9525F);
  static const _gradientEndColor = Color(0xEEEF7D85);
  static const _outerSize = 90.0;
  static const _buttonSize = 80.0;
  int _index = 0;
  final PageController _controller = PageController();
  final List<Widget> _subPage = [
    OnboardingWidget(
      index: 0,
      title: "Welcome to Luppy",
      subTitle: "With our easy-to-use app, you can browse profiles, send messages, and arrange meetups with other dog owners in your area.",
      imgPath: AppAssets.onboardingImage1,
    ),
    OnboardingWidget(
      index: 1,
      title: "Create your dog's profile.",
      subTitle: "Include information about your dog's breed, size, temperament, energy level, and play style.",
      imgPath: AppAssets.onboardingImage2,
      subtitleBelowImage: true,
    ),
    OnboardingWidget(
      index: 2,
      title: "Start swiping!",
      subTitle: "Once you've created your dog's profile, you can start swiping through potential matches.",
      imgPath: AppAssets.onboardingImage3,
    ),
  ];
  double curPage() => _controller.page ?? _index.toDouble();
  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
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
            Expanded(
              child: PageView(
                controller: _controller,
                children: _subPage,
                onPageChanged: (index) => setState(() {
                  _index = index;
                }),
              ),
            ),
            SizedBox(
              child: Column(
                children: [
                  AnimatedBuilder(
                    animation: _controller,
                    builder: (context, child) {
                      return Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        spacing: 10,
                        children: List.generate(_subPage.length, (dotIndex) {
                          final distance = (curPage() - dotIndex).abs();
                          final intensity = (1.0 - distance)
                              .clamp(0.0, 1.0)
                              .toDouble();

                          return SizedBox.square(
                            dimension: 12,
                            child: DecoratedBox(
                              decoration: BoxDecoration(
                                shape: BoxShape.circle,
                                color: Color.lerp(
                                  Colors.white,
                                  Colors.amber,
                                  intensity,
                                ),
                              ),
                            ),
                          );
                        }),
                      );
                    },
                  ),
                  SizedBox(height: 50),
                  SizedBox(
                    height: _outerSize,
                    width: _outerSize,
                    child: Stack(
                      alignment: Alignment.center, // 将进度环和按钮中心对齐。
                      children: [
                        SizedBox.expand(
                          child: TweenAnimationBuilder<double>(
                            tween: Tween<double>(begin: 0.0, end: 1.0),
                            duration: const Duration(milliseconds: 250),
                            curve: Curves.easeInOutCubic,
                            builder: (context, entrance, child) {
                              return AnimatedBuilder(
                                animation: _controller,
                                builder: (context, child) {
                                  final progress =
                                      ((curPage() + 1) / _subPage.length)
                                          .clamp(0.0, 1.0)
                                          .toDouble();
                                  return CircularProgressIndicator(
                                    value: progress * entrance,
                                    color: _primaryColor, // 已完成进度弧线的颜色。
                                  );
                                },
                              );
                            },
                          ),
                        ),
                        // Material 提供水波纹画布；Ink 绘制渐变，使点击反馈可见。
                        Material(
                          color: Colors.transparent, // 让下方 Ink 的渐变承担背景绘制。
                          shape: const CircleBorder(), // Material 画布使用圆形边界。
                          clipBehavior: Clip.antiAlias, // 沿圆形边界抗锯齿裁剪内容和水波纹。
                          child: Ink(
                            width: _buttonSize, // 内侧可点击按钮的宽度为 80。
                            height: _buttonSize, // 内侧可点击按钮的高度为 80。
                            decoration: const BoxDecoration(
                              shape: BoxShape.circle, // 渐变背景绘制为圆形。
                              gradient: LinearGradient(
                                begin: Alignment.topRight, // 渐变从右上角开始。
                                end: Alignment.bottomLeft, // 渐变在左下角结束。
                                colors: [
                                  _primaryColor,
                                  _gradientEndColor,
                                ], // 依次为起点色和终点色。
                              ),
                            ),
                            child: InkWell(
                              customBorder:
                                  const CircleBorder(), // 水波纹与高亮使用圆形边界。
                              // 保留占位点击行为，下一步逻辑暂不接入。
                              onTap: () {
                                final int idx = _index + 1;
                                _controller.animateToPage(
                                  idx.clamp(0, _subPage.length - 1),
                                  duration: Duration(milliseconds: 300),
                                  curve: Curves.easeInCubic,
                                );
                              },
                              child: Center(
                                child: ImageIcon(
                                  AssetImage(
                                    AppAssets.arrowForward,
                                  ), // 下一步箭头的本地资源。
                                  color: AppColors.lightTextColor, // 将图标着色为浅色。
                                  size: 24, // 图标布局尺寸为 24 个逻辑像素。
                                ),
                              ),
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ],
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
