import 'package:shared_preferences/shared_preferences.dart';

class Setting {
  bool ?isDark;
  String ?language;
  Setting({this.isDark,this.language});
  static Future<void> addThemePref({required bool isDark}) async {
    final SharedPreferences pref = await SharedPreferences.getInstance();
    pref.setBool("isDark", isDark);
  }
  static Future<void> addlanguagePref({required String lang}) async {
    final SharedPreferences pref = await SharedPreferences.getInstance();
    pref.setString("language", lang);
  }
}
