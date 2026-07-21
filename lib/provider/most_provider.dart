import 'package:flutter/cupertino.dart';

import '../utils/shared_prefe.dart';

class MostProvider extends ChangeNotifier {
  List<int> mostRecent = [];

  Future<void> loadMost() async {
    mostRecent = await SharedPref.getMostRecently();
    notifyListeners();
  }
}
