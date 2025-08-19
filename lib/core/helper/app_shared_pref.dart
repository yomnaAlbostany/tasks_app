import 'package:shared_preferences/shared_preferences.dart';

class AppSharedPref {
  static late SharedPreferences sharedPreferences;
  static init() async {
    sharedPreferences = await SharedPreferences.getInstance();
  }

  static setbool(String key, bool value) async {
    await sharedPreferences.setBool(key, value);
  }

  static bool? getbool(String key) {
    return sharedPreferences.getBool(key);
  }
}
