import 'package:get_it/get_it.dart';
import 'package:nest_front_end/helpers/navigation_service.dart';

GetIt locator = GetIt.instance;

void setupLocator() {
  locator.registerLazySingleton(() => NavigationService());
}
