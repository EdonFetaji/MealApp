import 'package:flutter/material.dart';
import 'package:lab_2_mis/models/meal.dart';
import 'package:lab_2_mis/screens/recipe_screen.dart';

import '../services/favorite_service.dart';

class MealCard extends StatefulWidget {
  final Meal meal;

  MealCard(this.meal);

  @override
  State<StatefulWidget> createState() {
    return _MealState();
  }
}

class _MealState extends State<MealCard> {
  final FavoriteService _favoriteService = FavoriteService();
  late bool isFavorite = _favoriteService.isInFavorites(widget.meal.id);

  void _toggleFavorite() {
    setState(() {
      isFavorite = !isFavorite;
      if (isFavorite) {
        _favoriteService.addFavorite(widget.meal);
      } else {
        _favoriteService.removeFromFavorites(widget.meal.id);
      }
    });
  }

  void onMealStateChanged() {
    setState(() {
      isFavorite = _favoriteService.isInFavorites(widget.meal.id);
    });
  }

  @override
  void initState() {
    super.initState();
    _favoriteService.addMealListener(widget.meal.id, onMealStateChanged);
  }

  @override
  void dispose() {
    super.dispose();
    _favoriteService.removeMealListener(widget.meal.id, onMealStateChanged);
  }

  @override
  Widget build(BuildContext context) {
    return Card(
      elevation: 3,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      child: GestureDetector(
        onTap: () {
          Navigator.push(
            context,
            MaterialPageRoute(
              builder: (context) => RecipeScreen(widget.meal.id, isFavorite),
            ),
          );
        },
        child: Column(
          children: [
            Expanded(
              child: ClipRRect(
                borderRadius: BorderRadius.vertical(top: Radius.circular(12)),
                child: Image.network(
                  widget.meal.imgurl,
                  width: double.infinity,
                  fit: BoxFit.cover,
                  errorBuilder: (context, error, stackTrace) {
                    return Container(
                      color: Colors.grey[300],
                      child: const Icon(Icons.broken_image, size: 50),
                    );
                  },
                  loadingBuilder: (context, child, loadingProgress) {
                    if (loadingProgress == null) return child;
                    return Container(
                      color: Colors.grey[200],
                      child: Center(
                        child: CircularProgressIndicator(
                          value: loadingProgress.expectedTotalBytes != null
                              ? loadingProgress.cumulativeBytesLoaded /
                                    loadingProgress.expectedTotalBytes!
                              : null,
                        ),
                      ),
                    );
                  },
                ),
              ),
            ),
            Padding(
              padding: const EdgeInsets.all(8.0),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.start,
                children: [
                  Expanded(
                    child: Text(
                      widget.meal.name,
                      style: TextStyle(fontSize: 18, color: Colors.brown),
                      maxLines: 2,
                      overflow: TextOverflow.ellipsis,
                      softWrap: true,
                      textAlign: TextAlign.center,
                      selectionColor: Color.fromRGBO(252, 245, 232, 100),
                    ),
                  ),
                  IconButton(
                    onPressed: _toggleFavorite,
                    icon: Icon(
                      isFavorite ? Icons.favorite : Icons.favorite_border,
                      color: isFavorite ? Colors.red : Colors.brown,
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
