import 'package:flutter/material.dart';
import 'package:petdating/core/app_texts.dart';

class OnboardingWidget extends StatelessWidget {
  const new({
    super.key,
    required this.index,
    required this.title,
    required this.subTitle,
    required this.imgPath,
    this.subtitleBelowImage = false,
  });
  final int index;
  final String title;
  final String subTitle;
  final String imgPath;
  final bool subtitleBelowImage;
  @override
  Widget build(BuildContext context) {
    // 内容按自身高度排列；安全区域、页面边距和滚动由父页面负责。
    return Center(
      child: Padding(
        padding: const EdgeInsets.all(8.0),
        child: Column(
          mainAxisSize: MainAxisSize.min, // 纵向仅占内容所需高度，便于父页面滚动。
          spacing: 10, // 相邻内容区域的垂直间距，单位为逻辑像素。
          children: [
            // 文案区域：标题与描述均居中，换行时保持一致的对齐方式。
            AppTexts.bold(
              text: title, // 引导页标题。
              align: TextAlign.center, // 标题换行后仍水平居中。
            ),
            if (!subtitleBelowImage)
              AppTexts.light(
                // 引导页功能介绍，宽度不足时由 Text 自动换行。
                text: subTitle,
                align: TextAlign.center, // 描述的每一行均水平居中。
              ),
            // 插图区域：限制大屏上的尺寸，并在窄屏中按比例缩小。
            ConstrainedBox(
              constraints: const BoxConstraints(
                maxWidth: 360, // 插图最大宽度；父级更窄时遵循父级约束。
                maxHeight: 320, // 插图最大高度，避免占用过多纵向空间。
              ),
              child: Image.asset(
                imgPath, // 当前引导页的本地插图资源。
                fit: BoxFit.contain, // 保持图片比例并完整显示，不裁切内容。
                excludeFromSemantics: true, // 装饰性插图不参与读屏朗读。
              ),
            ),
            if (subtitleBelowImage)
              AppTexts.light(
                // 引导页功能介绍，宽度不足时由 Text 自动换行。
                text: subTitle,
                align: TextAlign.center, // 描述的每一行均水平居中。
              ),
          ],
        ),
      ),
    );
  }
}
