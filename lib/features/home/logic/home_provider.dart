import 'package:flutter/material.dart';
import 'package:task_app/core/helper/app_shared_pref.dart';

class HomeProvider extends ChangeNotifier {
  bool isDark = false;
  changeTheme(bool value) async {
    await AppSharedPref.setbool('isDark', value);
    isDark = AppSharedPref.getbool('isDark') ?? false;
    notifyListeners();
  }
}
