import 'package:flutter/material.dart';
import 'package:nest_front_end/helpers/constants.dart';
import 'package:nest_front_end/helpers/locator.dart';
import 'package:nest_front_end/helpers/navigation_service.dart';
import 'package:nest_front_end/pages/parent_page.dart';
import 'package:intl/date_symbol_data_local.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await initializeDateFormatting('es');
  setupLocator();
  runApp(const App());
}

class App extends StatelessWidget {
  const App({super.key});
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'NEST',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        textTheme: Theme.of(context).textTheme.apply(fontFamily: 'Montserrat'),
        colorScheme: ColorScheme.fromSeed(seedColor: emerald),
      ),
      navigatorKey: locator<NavigationService>().navigatorKey,
      initialRoute: parentRoute,
      onGenerateRoute: generateRoute,
      home: ParentPage(),
    );
  }
}
