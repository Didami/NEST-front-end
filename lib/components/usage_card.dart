import 'package:auto_size_text/auto_size_text.dart';
import 'package:flutter/material.dart';
import 'package:nest_front_end/helpers/constants.dart';

class ApplianceCard extends StatelessWidget {
  final Size size;
  final int index;
  final String title;
  final String label;
  final String iconName;

  const ApplianceCard({
    super.key,
    required this.size,
    required this.index,
    required this.title,
    required this.label,
    required this.iconName,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: deepsea,
        borderRadius: BorderRadius.circular(12),
      ),
      margin: EdgeInsets.only(
        left: index == 0 ? 0 : safeSpacing / 2,
        right: index == 5 ? 0 : safeSpacing / 2,
      ),
      padding: EdgeInsets.all(safeSpacing * size.width / 390),
      width: (size.width - doubleSpacing) / 3,
      child: LayoutBuilder(
        builder: (_, constraints) {
          return Column(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              SizedBox(
                width: constraints.maxWidth,
                height: constraints.maxHeight / 6,
                child: AutoSizeText(
                  title,
                  textAlign: TextAlign.center,
                  maxFontSize: 32,
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 32,
                    fontWeight: FontWeight.w500,
                  ),
                ),
              ),
              Spacer(),
              Stack(
                alignment: Alignment.center,
                children: [
                  SizedBox(
                    width: constraints.maxWidth - safeSpacing / 2,
                    child: ShaderMask(
                      shaderCallback: (bounds) =>
                          LinearGradient(
                            colors: [emerald, seagreen],
                            begin: Alignment.topLeft,
                            end: Alignment.bottomRight,
                          ).createShader(
                            Rect.fromLTWH(0, 0, bounds.width, bounds.height),
                          ),
                      blendMode: BlendMode.srcIn,
                      child: Image.asset('assets/images/ring.png'),
                    ),
                  ),
                  SizedBox(
                    width: constraints.maxWidth / 3,
                    child: Image.asset(
                      'assets/images/$iconName.png',
                      color: Colors.white.withAlpha(51),
                    ),
                  ),
                ],
              ),
              Container(
                height: constraints.maxHeight / 8,
                width: constraints.maxWidth / 2,
                alignment: Alignment.center,
                child: AutoSizeText(
                  label,
                  textAlign: TextAlign.center,
                  maxLines: 1,
                  minFontSize: 8,
                  maxFontSize: 32,
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 32,
                    fontWeight: FontWeight.w500,
                  ),
                ),
              ),
              SizedBox(height: safeSpacing),
            ],
          );
        },
      ),
    );
  }
}
