import 'dart:ui';

import 'package:flutter/material.dart';

class AppState extends ChangeNotifier {
  static final AppState _singleton = AppState._internal();

  AppState._internal();

  factory AppState() => _singleton;

  ThemeMode? themeChoisi;

  bool estConnect = false;

  // Notifier tous les widjets abonnes a notre instance
  void update(VoidCallback callback) {
    callback();
    notifyListeners(); // rebiulder toutes les pages abonnes
  }
}
