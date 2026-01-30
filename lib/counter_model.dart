
import 'package:flutter/material.dart';

class FavoriteProvider extends ChangeNotifier {
  final Set<int> _favorites = {};

  bool isFavorite(int index) {
    return _favorites.contains(index);
  }

  void toggleFavorite(int index) {

    if (_favorites.contains(index)) {
      _favorites.remove(index);

    } else {
      _favorites.add(index);
    }
    notifyListeners();
  }

}