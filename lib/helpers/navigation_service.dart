import 'dart:io';
import 'package:flutter/cupertino.dart';
import 'package:nest_front_end/pages/parent_page.dart';
import 'package:page_transition/page_transition.dart';

class NavigationService {
  final GlobalKey<NavigatorState> navigatorKey = GlobalKey<NavigatorState>();

  List<String> routeHistory = [parentRoute];

  String get currentRouteName => routeHistory.last;
  String get lastRouteName => routeHistory.length > 1
      ? routeHistory[routeHistory.length - 2]
      : currentRouteName;

  void removeLastRoute() {
    if (Platform.isAndroid && routeHistory.length > 1) {
      routeHistory.removeLast();
    }
  }

  Future<dynamic>? navigateTo(String routeName) {
    if (currentRouteName == routeName) return null;
    routeHistory.add(routeName);
    return navigatorKey.currentState?.pushNamed(routeName);
  }

  void goBack() {
    if (routeHistory.length > 1) {
      navigatorKey.currentState?.pop();
      routeHistory.removeLast();
    }
  }

  Future<dynamic>? goBackAndNavigateTo(String routeName) {
    if (currentRouteName == routeName) return null;
    routeHistory.add(routeName);
    return navigatorKey.currentState?.popAndPushNamed(routeName);
  }
}

// Routes
const String parentRoute = '/parent';

// Router
Route<dynamic> generateRoute(RouteSettings settings) {
  switch (settings.name) {
    case parentRoute:
      return PageTransition(
        child: ParentPage(),
        settings: settings,
        type: PageTransitionType.bottomToTop,
      );
    default:
      return PageTransition(
        child: ParentPage(),
        settings: settings,
        type: PageTransitionType.bottomToTop,
      );
  }
}
