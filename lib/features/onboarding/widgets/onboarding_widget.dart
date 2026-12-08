import 'package:flutter/material.dart';
import 'package:petdating/core/app_texts.dart';

/// 展示单页引导文案，并按 [imgIdx] 将插图放在指定位置。
class OnboardingWidget extends StatelessWidget {
  const new({
    super.key,
    required this.title,
    required this.subTitle,
    required this.imgPath,
    this.imgIdx = 2,
  });
  final String title;
  final String subTitle;
  final String imgPath;
  /// 插图在文案中的位置。
  ///
  /// `0` 放在标题前，`1` 放在标题和描述之间，`2` 放在描述后。
  /// 其他值会隐藏插图。
  final int imgIdx;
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
            // 顶部插图在标题前展示，例如欢迎页的主视觉。
            if (imgIdx == 0) _assetImg(imgPath: imgPath),
            AppTexts.bold(
              text: title, // 引导页标题。
              align: TextAlign.center, // 标题换行后仍水平居中。
            ),
            // 中间插图把标题和描述分隔开。
            if (imgIdx == 1) _assetImg(imgPath: imgPath),
            AppTexts.light(
              // 引导页功能介绍，宽度不足时由 Text 自动换行。
              text: subTitle,
              align: TextAlign.center, // 描述的每一行均水平居中。
            ),
            // 底部插图在默认布局中跟随描述文字。
            if (imgIdx == 2) _assetImg(imgPath: imgPath),
          ],
        ),
      ),
    );
  }
}

// 复用插图的尺寸限制和显示方式，让各位置的插图保持一致。
class _assetImg extends StatelessWidget {
  const new({required this.imgPath});
  final String imgPath;

  @override
  Widget build(BuildContext context) {
    return ConstrainedBox(
      constraints: const BoxConstraints(
        maxWidth: 360, // 插图最大宽度；父级更窄时遵循父级约束。
        maxHeight: 320, // 插图最大高度，避免占用过多纵向空间。
      ),
      child: Image.asset(
        imgPath, // 当前引导页的本地插图资源。
        fit: BoxFit.contain, // 保持图片比例并完整显示，不裁切内容。
        excludeFromSemantics: true, // 装饰性插图不参与读屏朗读。
      ),
    );
  }
}
