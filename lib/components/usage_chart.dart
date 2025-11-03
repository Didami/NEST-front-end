import 'package:fl_chart/fl_chart.dart';
import 'package:flutter/material.dart';
import 'package:nest_front_end/helpers/constants.dart';

class UsageChart extends StatefulWidget {
  final double width;
  final double height;
  final List<double> values;

  const UsageChart({
    super.key,
    required this.width,
    required this.height,
    required this.values,
  });

  @override
  State<UsageChart> createState() => _UsageChartState();
}

class _UsageChartState extends State<UsageChart> {
  final List<Color> gradientColors = [seagreen, emerald];

  final _graphLine = FlLine(color: lightgray.withAlpha(55), strokeWidth: 0.5);

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      scrollDirection: Axis.horizontal,
      child: SizedBox(
        width: widget.width * 1.5,
        height: widget.height,
        child: LineChart(mainData()),
      ),
    );
  }

  double mapConsumptionToChart(double consumption) {
    return (consumption / 10).clamp(1, 5);
  }

  Widget bottomTitleWidgets(double value, TitleMeta meta) {
    const style = TextStyle(
      color: Colors.white,
      fontSize: 10,
      fontWeight: FontWeight.w500,
    );

    if (value % 2 != 0) return Container();

    return SideTitleWidget(
      meta: meta,
      space: 8,
      child: Text('${value.toInt()}', style: style),
    );
  }

  Widget leftTitleWidgets(double value, TitleMeta meta) {
    if (value < 1 || value > 5) {
      return Container();
    }

    const style = TextStyle(
      color: lightgray,
      fontSize: 10,
      fontWeight: FontWeight.w500,
    );

    String text = switch (value.toInt()) {
      1 => '10 kW/h',
      2 => '20 kW/h',
      3 => '30 kW/h',
      4 => '40 kW/h',
      5 => '50 kW/h',
      _ => '',
    };

    return SideTitleWidget(
      meta: meta,
      space: 6,
      child: Text(text, style: style, textAlign: TextAlign.left),
    );
  }

  LineChartData mainData() {
    return LineChartData(
      clipData: FlClipData.none(),
      lineTouchData: LineTouchData(
        enabled: true,
        touchTooltipData: LineTouchTooltipData(
          fitInsideVertically: true,
          tooltipPadding: EdgeInsets.symmetric(horizontal: 10, vertical: 6),
          getTooltipItems: (List<LineBarSpot> touchedSpots) {
            return touchedSpots.map((spot) {
              final realValue = (spot.y * 10).toStringAsFixed(0);
              return LineTooltipItem(
                '$realValue kW/h',
                const TextStyle(
                  color: Colors.white,
                  fontWeight: FontWeight.w600,
                  fontSize: 12,
                ),
              );
            }).toList();
          },
        ),
      ),
      gridData: FlGridData(
        show: true,
        drawVerticalLine: true,
        horizontalInterval: 1,
        verticalInterval: 2,
        getDrawingHorizontalLine: (_) => _graphLine,
        getDrawingVerticalLine: (_) => _graphLine,
      ),
      titlesData: FlTitlesData(
        show: true,
        rightTitles: AxisTitles(sideTitles: SideTitles(showTitles: false)),
        topTitles: AxisTitles(sideTitles: SideTitles(showTitles: false)),
        bottomTitles: AxisTitles(
          sideTitles: SideTitles(
            showTitles: true,
            reservedSize: 30,
            interval: 2,
            getTitlesWidget: bottomTitleWidgets,
          ),
        ),
        leftTitles: AxisTitles(
          sideTitles: SideTitles(
            showTitles: true,
            interval: 1,
            getTitlesWidget: leftTitleWidgets,
            reservedSize: 55,
          ),
        ),
      ),
      borderData: FlBorderData(
        show: true,
        border: Border(
          left: BorderSide(color: lightgray, width: 0.5),
          bottom: BorderSide(color: lightgray, width: 0.5),
        ),
      ),
      minX: 1,
      maxX: 31,
      minY: 1,
      maxY: 5.5,
      lineBarsData: [
        LineChartBarData(
          spots: widget.values.indexed.map((e) {
            final index = e.$1 + 1;
            final value = e.$2;
            return FlSpot(index.toDouble(), mapConsumptionToChart(value));
          }).toList(),
          isCurved: true,
          gradient: LinearGradient(colors: gradientColors),
          barWidth: 4,
          isStrokeCapRound: true,
          dotData: FlDotData(show: true),
          belowBarData: BarAreaData(
            show: true,
            gradient: LinearGradient(
              colors: gradientColors.map((c) => c.withOpacity(0.3)).toList(),
            ),
          ),
        ),
      ],
    );
  }
}
