import "package:flutter/material.dart";

class AppState extends ChangeNotifier {
  int _tabIndex = 0;
  bool _darkTheme = true;
  String _language = "FR";
  bool _isGuest = true;
  final List<String> _favorites = [];
  final List<String> _history = [];

  int get tabIndex => _tabIndex;
  bool get darkTheme => _darkTheme;
  String get language => _language;
  bool get isGuest => _isGuest;
  List<String> get favorites => List.unmodifiable(_favorites);
  List<String> get history => List.unmodifiable(_history);

  void setTab(int index) {
    _tabIndex = index;
    notifyListeners();
  }

  void setLanguage(String value) {
    _language = value;
    notifyListeners();
  }

  void toggleTheme() {
    _darkTheme = !_darkTheme;
    notifyListeners();
  }

  void setGuestMode(bool value) {
    _isGuest = value;
    notifyListeners();
  }

  void addFavorite(String item) {
    if (!_favorites.contains(item)) {
      _favorites.add(item);
      notifyListeners();
    }
  }

  void addHistory(String item) {
    _history.insert(0, item);
    if (_history.length > 20) {
      _history.removeLast();
    }
    notifyListeners();
  }
}
