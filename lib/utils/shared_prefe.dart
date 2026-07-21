import 'package:shared_preferences/shared_preferences.dart';

class SharedPref {
  static const String mostRecentlyKey = "mostRecentlyKey";

  static saveMostRecently(int newIndex) async {
    final SharedPreferences pref = await SharedPreferences.getInstance();

   
    List<String> mostList = pref.getStringList(mostRecentlyKey) ?? [];

    mostList.insert(0,newIndex.toString());
    if(mostList.length > 5){
      mostList = mostList.sublist(0,5);
    }
    print(mostList);
    await pref.setStringList(mostRecentlyKey, mostList);
  }

  static getMostRecently() async {
    final SharedPreferences pref = await SharedPreferences.getInstance();
    List<String> mostRecentlyAsString =
        pref.getStringList(mostRecentlyKey) ?? [];

    List<int> mostRecentlyAsIni = mostRecentlyAsString
        .map((element) => int.parse(element))
        .toList();

    return mostRecentlyAsIni.toSet().toList();
  }
}
