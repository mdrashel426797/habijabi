



// import 'package:shared_preferences/shared_preferences.dart';
//
// class SharedPrefsHelper {
//   static const String onBoarding = "onBoarding";
// }
// class SharedPrefsValue {
//   static Future setBool(String key, bool value) async {
//     SharedPreferences preferences = await SharedPreferences.getInstance();
//     await preferences.setBool(key, value);
//   }
//   static Future getBool(String key, bool value) async {
//     SharedPreferences preferences = await SharedPreferences.getInstance();
//     return preferences.getBool(key,);
//   }
// }


//<<<<<<<syntex shared preferences>>>>>>>>>>>>>>




import 'package:shared_preferences/shared_preferences.dart';

class SharedPrefsHelper {
  static const String onBoarding = "onBoarding";
//<<<<<<<<<<<<DATA SET>>>>>>>>>
  static Future<void> setBool(String key, bool value) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setBool(key, value);
  }
  //<<<<<<<<<<<DATA GET>>>>>>>>>>>>>

  static Future<bool> getBool(String key, {bool defaultValue = false}) async {
    final prefs = await SharedPreferences.getInstance();
    return prefs.getBool(key) ?? defaultValue;
  }
}


