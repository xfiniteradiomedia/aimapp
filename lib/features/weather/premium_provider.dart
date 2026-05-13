import 'package:flutter/material.dart';

class PremiumProvider extends ChangeNotifier {
  bool _isPremium = false;
  String _planName = 'Free';

  bool get isPremium => _isPremium;
  String get planName => _planName;

  void upgradeToPremium(String plan) {
    _isPremium = true;
    _planName = plan;
    notifyListeners();
  }
}
