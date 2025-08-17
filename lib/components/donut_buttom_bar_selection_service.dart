import 'package:donut_shop/utilities/constants.dart' as constants;
import 'package:flutter/material.dart';

class DonutBottomBarSelectionService extends ChangeNotifier {

  String? tabSelection = 'main';

  void setTabSelection(String selection) {
    constants.Utilities.mainListNav.currentState!.pushReplacementNamed('/' + selection);
    tabSelection = selection;
    notifyListeners();
  }
}
