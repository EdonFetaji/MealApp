import 'package:flutter/material.dart';
import 'package:lab_2_mis/models/meal.dart';
import 'package:lab_2_mis/services/api_service.dart';
import 'package:lab_2_mis/services/favorite_service.dart';
import 'package:lab_2_mis/widgets/meal_card.dart';

class FavoriteScreen extends StatefulWidget {
  @override
  State<StatefulWidget> createState() {
    return _FavoriteState();
  }
}

class _FavoriteState extends State<FavoriteScreen> {
  final FavoriteService _favoriteService = FavoriteService();
  late final List<Meal> _favMeals = _favoriteService.getFavoriteMeals();

  void toggleFavorite(Meal meal, bool isFavorite) {
    setState(() {
      if (isFavorite) {
        _favoriteService.addFavorite(meal);
      } else {
        _favoriteService.removeFromFavorites(meal.id);
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Color.fromRGBO(84, 39, 23, 100),
        title: Text(
          "Favorite Recipes",
          style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold),
        ),
        animateColor: true,
        primary: true,
      ),
      body: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 16.0, vertical: 8.0),
        child: GridView.builder(
          gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
            crossAxisCount: 1,
            mainAxisSpacing: 16,
            childAspectRatio: 1.3,
          ),
          itemCount: _favMeals.length,
          itemBuilder: (context, idx) {
            return MealCard(
              _favMeals[idx]
            );
          },
        ),
      ),
    );
  }
}