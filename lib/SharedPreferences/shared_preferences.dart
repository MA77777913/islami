import 'package:shared_preferences/shared_preferences.dart';

class SharedPrefe {

  static const String isFirstTime = "isFirstTime";

  static late SharedPreferences prefs;

  static Future<void> init() async{
    prefs = await SharedPreferences.getInstance();
  }

  static Future<void> saveIntro() async{
   await prefs.setBool(isFirstTime, false);
     }
     static bool isFirstTimes() {
   return prefs.getBool(isFirstTime) ?? true;
     }
}