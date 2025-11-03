import 'package:auto_size_text/auto_size_text.dart';
import 'package:flutter/material.dart';
import 'package:nest_front_end/components/gradient_text.dart';
import 'package:nest_front_end/helpers/constants.dart';

class InfoWidget extends StatelessWidget {
  final double height;
  final double width;
  final bool isSmall;
  final bool bordered;
  final String title;
  final String header;
  final String? subheader;

  const InfoWidget({
    super.key,
    required this.height,
    required this.width,
    required this.title,
    required this.header,
    this.isSmall = false,
    this.bordered = false,
    this.subheader,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      height: height,
      width: width,
      padding: EdgeInsets.all(isSmall ? safeSpacing : standardSpacing),
      decoration: BoxDecoration(
        color: deepsea,
        border: bordered ? BoxBorder.all(color: emerald, width: 1) : null,
        borderRadius: BorderRadius.circular(12),
      ),
      child: LayoutBuilder(
        builder: (context, constraints) {
          final totalHeight = constraints.maxHeight;
          final totalWidth = constraints.maxWidth;

          // Porcentajes del layout
          final titleHeight = totalHeight * (isSmall ? 0.25 : 0.2);
          final currencyHeight = totalHeight * (isSmall ? 0.25 : 0.15);
          final subheaderHeight = totalHeight * 0.2;

          Widget buildText(
            String text, {
            TextStyle? style,
            double maxFontSize = 42,
          }) {
            return isSmall
                ? AutoSizeText(
                    text,
                    maxLines: 2,
                    minFontSize: 12,
                    maxFontSize: maxFontSize,
                    textAlign: TextAlign.center,
                    style: style,
                  )
                : FittedBox(
                    fit: BoxFit.scaleDown,
                    child: GradientText(
                      text: text,
                      textAlign: TextAlign.center,
                      maxFontSize: maxFontSize,
                      style: style,
                      gradient: LinearGradient(
                        colors: [seagreen, emerald],
                        begin: Alignment.topCenter,
                        end: Alignment.bottomCenter,
                      ),
                    ),
                  );
          }

          return SizedBox(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // TITLE
                SizedBox(
                  height: titleHeight,
                  width: totalWidth,
                  child: AutoSizeText(
                    title,
                    maxLines: 1,
                    minFontSize: 10,
                    maxFontSize: 20,
                    textAlign: TextAlign.left,
                    style: TextStyle(
                      fontSize: 20,
                      color: Colors.white,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                ),

                SizedBox(height: isSmall ? safeSpacing / 2 : safeSpacing),

                // HEADER + CURRENCY + SUBHEADER
                Expanded(
                  child: SizedBox(
                    child: Center(
                      child: Column(
                        children: [
                          Flexible(
                            child: SizedBox(
                              width: totalWidth,
                              child: Center(
                                child: buildText(
                                  header,
                                  style: TextStyle(
                                    fontWeight: FontWeight.bold,
                                    fontSize: 48,
                                    color: emerald,
                                  ),
                                  maxFontSize: 48,
                                ),
                              ),
                            ),
                          ),

                          SizedBox(
                            height: currencyHeight,
                            child: Center(
                              child: buildText(
                                'MXN',
                                style: TextStyle(
                                  fontWeight: FontWeight.bold,
                                  fontSize: 32,
                                  color: emerald,
                                ),
                                maxFontSize: 32,
                              ),
                            ),
                          ),

                          if (subheader != null) SizedBox(height: safeSpacing),

                          if (subheader != null)
                            SizedBox(
                              height: subheaderHeight,
                              width: totalWidth,
                              child: Center(
                                child: AutoSizeText(
                                  subheader!,
                                  maxLines: 1,
                                  minFontSize: 12,
                                  maxFontSize: 32,
                                  textAlign: TextAlign.center,
                                  style: TextStyle(
                                    color: lightgray,
                                    fontSize: 32,
                                    fontWeight: FontWeight.w600,
                                  ),
                                ),
                              ),
                            ),
                        ],
                      ),
                    ),
                  ),
                ),
              ],
            ),
          );
        },
      ),
    );
  }
}
