import 'dart:collection';
import 'package:flutter/material.dart';
import 'package:lab_2_mis/models/meal.dart';

class FavoriteService extends ChangeNotifier {
  static final FavoriteService _instance = FavoriteService._internal();

  factory FavoriteService() {
    return _instance;
  }

  FavoriteService._internal() {}

  final Map<int, Meal> _favorites = HashMap<int, Meal>();

  // Track listeners for specific meal IDs
  final Map<int, List<VoidCallback>> _mealListeners = {};

  List<Meal> getFavoriteMeals() {
    return List.from(_favorites.values);
  }

  bool isInFavorites(int mealId) {
    return _favorites.containsKey(mealId);
  }

  void addFavorite(Meal meal) {
    _favorites.putIfAbsent(meal.id, () => meal);
    print("Added meal with id ${(meal.id)}");
    notifyListeners();
    _notifyMealListeners(meal.id);
  }

  void removeFromFavorites(int mealId) {
    _favorites.remove(mealId);
    print("REMOVED meal with id ${(mealId)}");
    notifyListeners();
    _notifyMealListeners(mealId);
  }

  void addMealListener(int mealId, VoidCallback listener) {
    if (!_mealListeners.containsKey(mealId)) {
      _mealListeners[mealId] = [];
    }
    _mealListeners[mealId]!.add(listener);
  }

  void removeMealListener(int mealId, VoidCallback listener) {
    if (_mealListeners.containsKey(mealId)) {
      _mealListeners[mealId]!.remove(listener);
      if (_mealListeners[mealId]!.isEmpty) {
        _mealListeners.remove(mealId);
      }
    }
  }

  void _notifyMealListeners(int mealId) {
    if (_mealListeners.containsKey(mealId)) {
      for (var listener in _mealListeners[mealId]!) {
        listener();
      }
    }
  }
}
