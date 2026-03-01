import 'package:flutter/material.dart';

class GradientText extends StatelessWidget {
  final String text;
  final Gradient gradient;           // 渐变颜色
  final TextStyle? style;
  final TextAlign? textAlign;
  final int? maxLines;
  final TextOverflow? overflow;

  const GradientText(
    this.text, {
    super.key,
    required this.gradient,
    this.style,
    this.textAlign,
    this.maxLines,
    this.overflow,
  });

  @override
  Widget build(BuildContext context) {
    return ShaderMask(
      shaderCallback: (Rect bounds) {
        return gradient.createShader(bounds);   // 关键：把渐变应用到文字区域
      },
      blendMode: BlendMode.srcIn,               // 必须加这行！让渐变“染”到文字上
      child: Text(
        text,
        textAlign: textAlign,
        maxLines: maxLines,
        overflow: overflow,
        style: (style ?? const TextStyle()).copyWith(
          color: Colors.white,   // ← 必须设置为白色（或任意纯色），会被 ShaderMask 替换
        ),
      ),
    );
  }
}