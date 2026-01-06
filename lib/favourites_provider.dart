import 'package:flutter/material.dart';
import 'package:module/pet_model.dart';


class FavoritesProvider extends ChangeNotifier {
  final List<Pet> _favorites = [];

  List<Pet> get favorites => _favorites;

  void toggleFavorite(Pet pet) {
    if (_favorites.any((p) => p.id == pet.id)) {
      _favorites.removeWhere((p) => p.id == pet.id);
    } else {
      _favorites.add(pet);
    }
    notifyListeners();
  }

  bool isFavorite(String petId) {
    return _favorites.any((p) => p.id == petId);
  }
}
