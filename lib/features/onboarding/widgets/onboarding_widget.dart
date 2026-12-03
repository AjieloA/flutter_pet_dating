import 'package:flutter/material.dart';
import 'package:petdating/core/app_assets.dart';
import 'package:petdating/core/app_colors.dart';
import 'package:petdating/core/app_texts.dart';

class OnboardingWidget extends StatelessWidget {
  const new({super.key});

  @override
  Widget build(BuildContext context) {
    // 内容按自身高度排列；安全区域、页面边距和滚动由父页面负责。
    return Column(
      mainAxisSize: MainAxisSize.min, // 纵向仅占内容所需高度，便于父页面滚动。
      spacing: 10, // 相邻内容区域的垂直间距，单位为逻辑像素。
      children: [
        // 文案区域：标题与描述均居中，换行时保持一致的对齐方式。
        AppTexts.bold(
          text: 'Welcome to Luppy !', // 引导页标题。
          align: TextAlign.center, // 标题换行后仍水平居中。
        ),
        AppTexts.light(
          // 引导页功能介绍，宽度不足时由 Text 自动换行。
          text: 'With our easy-to-use app, you can browse profiles, send messages, and arrange meetups with other dog owners in your area.',
          align: TextAlign.center, // 描述的每一行均水平居中。
        ),
        // 插图区域：限制大屏上的尺寸，并在窄屏中按比例缩小。
        ConstrainedBox(
          constraints: const BoxConstraints(
            maxWidth: 360, // 插图最大宽度；父级更窄时遵循父级约束。
            maxHeight: 320, // 插图最大高度，避免占用过多纵向空间。
          ),
          child: Image.asset(
            AppAssets.onboardingImage1, // 当前引导页的本地插图资源。
            fit: BoxFit.contain, // 保持图片比例并完整显示，不裁切内容。
            excludeFromSemantics: true, // 装饰性插图不参与读屏朗读。
          ),
        ),
        const _PageIndicator(),
        const _NextButton(),
      ],
    );
  }
}

class _PageIndicator extends StatelessWidget {
  const _PageIndicator();

  @override
  Widget build(BuildContext context) {
    // 页码占位区域：保留三个相同圆点，仅由 Row 统一控制间距。
    return Row(
      mainAxisAlignment: MainAxisAlignment.center, // 将整组圆点水平居中。
      spacing: 10, // 相邻圆点边缘之间的水平间距。
      children: List.generate(
        3, // 暂时固定显示三个圆点，尚未绑定页面总数。
        (index) => SizedBox.square(
          dimension: 12, // 正方形宽高均为 12，即圆点直径。
          child: DecoratedBox(
            decoration: BoxDecoration(
              shape: BoxShape.circle, // 将装饰区域绘制为圆形。
              color: Theme.of(context).colorScheme.primaryContainer, // 使用主题配色。
            ),
          ),
        ),
      ),
    );
  }
}

class _NextButton extends StatelessWidget {
  const _NextButton();

  // 保留现有颜色及 EE 透明度，进度环和渐变起点共用主色。
  static const _primaryColor = Color(0xEEE9525F);
  static const _gradientEndColor = Color(0xEEEF7D85);
  static const _outerSize = 90.0;
  static const _buttonSize = 80.0;

  @override
  Widget build(BuildContext context) {
    // Stack 将外侧进度环与内侧按钮同心叠放，避免重复 Center。
    return SizedBox.square(
      dimension: _outerSize, // 整个进度按钮区域的宽高均为 90。
      child: Stack(
        alignment: Alignment.center, // 将进度环和按钮中心对齐。
        children: [
          // 进度暂为静态占位，不向读屏工具报告未经接入的页码。
          const ExcludeSemantics(
            child: SizedBox.expand(
              child: CircularProgressIndicator(
                value: 0.35, // 取值范围为 0～1，当前固定显示 35% 进度。
                color: _primaryColor, // 已完成进度弧线的颜色。
              ),
            ),
          ),
          // Material 提供水波纹画布；Ink 绘制渐变，使点击反馈可见。
          Semantics(
            label: 'Next', // 读屏工具使用的按钮名称。
            button: true, // 将该区域标识为按钮。
            child: Material(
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
                    colors: [_primaryColor, _gradientEndColor], // 依次为起点色和终点色。
                  ),
                ),
                child: InkWell(
                  customBorder: const CircleBorder(), // 水波纹与高亮使用圆形边界。
                  // 保留占位点击行为，下一步逻辑暂不接入。
                  onTap: () => {},
                  child: Center(
                    child: ImageIcon(
                      AssetImage(AppAssets.arrowForward), // 下一步箭头的本地资源。
                      color: AppColors.lightTextColor, // 将图标着色为浅色。
                      size: 24, // 图标布局尺寸为 24 个逻辑像素。
                    ),
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
