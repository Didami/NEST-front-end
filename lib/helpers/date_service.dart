import 'package:intl/intl.dart';

final class DateService {
  static String navBarDate() {
    return DateFormat.yMMMMd('es').format(DateTime.now());
  }
}
