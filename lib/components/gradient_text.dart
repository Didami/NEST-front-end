import 'package:auto_size_text/auto_size_text.dart';
import 'package:flutter/material.dart';

class GradientText extends StatelessWidget {
  final String text;
  final Gradient gradient;
  final TextAlign textAlign;
  final double minFontSize;
  final double maxFontSize;
  final TextStyle? style;

  const GradientText({
    super.key,
    required this.text,
    required this.gradient,
    this.textAlign = TextAlign.start,
    this.minFontSize = 22,
    this.maxFontSize = 42,
    this.style,
  });

  @override
  Widget build(BuildContext context) {
    return ShaderMask(
      blendMode: BlendMode.srcIn,
      shaderCallback: (bounds) => gradient.createShader(
        Rect.fromLTWH(0, 0, bounds.width, bounds.height),
      ),
      child: AutoSizeText(
        text,
        minFontSize: minFontSize,
        maxFontSize: maxFontSize,
        textAlign: textAlign,
        style: style,
      ),
    );
  }
}
