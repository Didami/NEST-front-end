import 'package:auto_size_text/auto_size_text.dart';
import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:nest_front_end/components/info_widget.dart';
import 'package:nest_front_end/components/usage_chart.dart';
import 'package:nest_front_end/components/usage_card.dart';
import 'package:nest_front_end/helpers/constants.dart';
import 'package:nest_front_end/models/appliance.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => HomePageState();
}

class HomePageState extends State<HomePage> {
  double estimatedUsage = 3258.17;
  int estimatedWattsUsage = 1800;
  double lastMonthUsage = 3748.23;
  double usageGoal = 3500;

  final List<Appliance> appliances = [
    Appliance(name: 'Cuarto 1', usage: '~1 kW', iconName: 'coworking'),
    Appliance(
      name: 'Cuarto 2',
      usage: '~0.6 kW',
      iconName: 'person-presenting',
    ),
    Appliance(name: 'Cuarto 3', usage: '~0.5 kW', iconName: 'machine-learning'),
  ];

  final List<double> statsValues = [
    42.5, 44.1, 43.7, 45.0, 46.2, 44.5, 40.8, // Semana 1
    43.3, 44.7, 45.5, 46.0, 44.8, 41.5, 39.9, // Semana 2
    42.8, 44.2, 43.9, 45.1, 46.3, 44.6, 41.0, // Semana 3
    43.1, 44.5, 45.2, 46.0, 44.9, 41.3, 40.2, // Semana 4
    43.0, 44.4, 45.0, // Últimos 3 días
  ];

  final NumberFormat formatter = NumberFormat('#,##0.00', 'en_US');

  void generateRandomProfile() {}

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size;

    return Scaffold(
      backgroundColor: Colors.transparent,
      body: Padding(
        padding: EdgeInsetsGeometry.only(top: safeSpacing / 2),
        child: ListView(
          padding: EdgeInsets.only(
            top: standardSpacing - safeSpacing / 2,
            bottom: doubleSpacing + size.height / 7,
          ),
          children: [
            SizedBox(height: safeSpacing),
            _infoSection(size),
            SizedBox(height: safeSpacing),
            _cfeGraphWidget(size),
            SizedBox(height: standardSpacing + safeSpacing),
            _sectionTitle('Sucediendo ahora:'),
            SizedBox(height: safeSpacing),
            _appliancesSection(size),
            SizedBox(height: standardSpacing + safeSpacing),
            _sectionTitle('Resumen estadístico:'),
            SizedBox(height: safeSpacing),
            _stats(size),
          ],
        ),
      ),
    );
  }

  Widget _cfeGraphWidget(Size size) {
    return Container(
      margin: EdgeInsets.symmetric(horizontal: standardSpacing),
      padding: EdgeInsets.all(standardSpacing),
      width: size.width - doubleSpacing,
      height: size.height / 7,
      decoration: BoxDecoration(
        color: deepsea,
        borderRadius: BorderRadius.circular(12),
      ),
      child: LayoutBuilder(
        builder: (_, constraints) {
          return Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Expanded(
                child: SizedBox(
                  width: constraints.maxWidth,
                  child: AutoSizeText(
                    'Gráfico estimado:',
                    minFontSize: 8,
                    maxFontSize: 20,
                    maxLines: 2,
                    style: TextStyle(
                      color: Colors.white,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                ),
              ),
              SizedBox(height: safeSpacing / 2),
              SizedBox(
                width: constraints.maxWidth,
                child: Transform.translate(
                  offset: Offset((constraints.maxWidth / 2) * 0.4, 0),
                  child: Image.asset(
                    'assets/images/caret-down.png',
                    color: Colors.white,
                    height: 28,
                  ),
                ),
              ),
              Container(
                height: constraints.maxHeight / 5,
                width: constraints.maxWidth,
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(
                    (constraints.maxHeight / 5) / 2,
                  ),
                  gradient: LinearGradient(
                    colors: [cfeGreen, cfeYellow, cfeRed],
                  ),
                ),
              ),
            ],
          );
        },
      ),
    );
  }

  Widget _sectionTitle(String title) {
    return Padding(
      padding: EdgeInsets.symmetric(horizontal: standardSpacing),
      child: AutoSizeText(
        title,
        style: TextStyle(
          color: Colors.white,
          fontSize: 24,
          fontWeight: FontWeight.w500,
        ),
      ),
    );
  }

  Widget _infoSection(Size size) {
    final formattedEstimatedUsage = formatter.format(estimatedUsage);
    final formattedLastMonthUsage = formatter.format(lastMonthUsage);
    final formattedUsageGoal = formatter.format(usageGoal);

    final smallWidgetHeight = (size.height / 4) / 2 - (safeSpacing / 2);
    final smallWidgetWidth =
        (size.width - doubleSpacing) * 3 / 8 - safeSpacing / 2;

    return Padding(
      padding: EdgeInsets.symmetric(horizontal: standardSpacing),
      child: Row(
        children: [
          InfoWidget(
            height: size.height / 4,
            width: (size.width - doubleSpacing) * 5 / 8 - safeSpacing / 2,
            title: 'Consumo estimado:',
            header: '\$$formattedEstimatedUsage',
            subheader: '~$estimatedWattsUsage kW/h',
          ),
          SizedBox(width: safeSpacing),
          Column(
            children: [
              InfoWidget(
                height: smallWidgetHeight,
                width: smallWidgetWidth,
                isSmall: true,
                title: 'Mes pasado:',
                header: '\$$formattedLastMonthUsage',
              ),
              SizedBox(height: safeSpacing),
              InfoWidget(
                height: smallWidgetHeight,
                width: smallWidgetWidth,
                isSmall: true,
                bordered: true,
                title: 'Objetivo:',
                header: '\$$formattedUsageGoal',
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _appliancesSection(Size size) {
    return SizedBox(
      width: size.width,
      height: ((size.width - doubleSpacing) / 3) * 3 / 2,
      child: ListView.builder(
        scrollDirection: Axis.horizontal,
        padding: EdgeInsets.symmetric(horizontal: standardSpacing),
        itemCount: appliances.length,
        itemBuilder: (context, index) {
          final appliance = appliances[index];
          return ApplianceCard(
            size: size,
            index: index,
            title: appliance.name,
            label: appliance.usage,
            iconName: appliance.iconName,
          );
        },
      ),
    );
  }

  Widget _stats(Size size) {
    return Container(
      decoration: BoxDecoration(
        color: deepsea,
        borderRadius: BorderRadius.circular(12),
      ),
      margin: EdgeInsets.symmetric(horizontal: standardSpacing),
      padding: EdgeInsets.all(safeSpacing),
      width: size.width - doubleSpacing,
      height: size.height / 4,
      child: LayoutBuilder(
        builder: (_, constraints) {
          return Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              SizedBox(
                width: constraints.maxWidth,
                height: constraints.maxHeight / 8,
                child: AutoSizeText(
                  'Consumo diario:',
                  maxFontSize: 16,
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 16,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ),
              SizedBox(height: safeSpacing),
              UsageChart(
                width: constraints.maxWidth,
                height: (constraints.maxHeight * 7 / 8) - safeSpacing,
                values: statsValues,
              ),
            ],
          );
        },
      ),
    );
  }
}
