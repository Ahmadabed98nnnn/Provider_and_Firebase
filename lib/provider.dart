import 'package:flutter/foundation.dart';

class ThemeProvider with ChangeNotifier {
  bool _dark = false;

  bool get isDark => _dark;

  void onDark() {
    _dark = !_dark;
    notifyListeners();
  }
}
