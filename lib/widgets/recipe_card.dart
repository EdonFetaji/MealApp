import 'package:flutter/material.dart';
import 'package:lab_2_mis/models/recipe.dart';
import 'package:lab_2_mis/screens/favorite_recipe_screen.dart';
import 'package:lab_2_mis/services/favorite_service.dart';
import 'package:url_launcher/url_launcher.dart';

class RecipeCard extends StatefulWidget {
  Recipe recipe;
  bool isFavorite;

  RecipeCard(this.recipe, this.isFavorite);

  @override
  State<RecipeCard> createState() => _RecipeCardState();
}

class _RecipeCardState extends State<RecipeCard> {
  bool _showIngredients = false;
  final FavoriteService _favoriteService = FavoriteService();

  void _launchYoutube(String url) async {
    final Uri youtubeUri = Uri.parse(url);
    if (await canLaunchUrl(youtubeUri)) {
      await launchUrl(youtubeUri, mode: LaunchMode.externalApplication);
    } else {
      print("Could not launch $url");
    }
  }

  void _toggleFavorite() {
    setState(() {
      widget.isFavorite = !widget.isFavorite;
      if (widget.isFavorite) {
        _favoriteService.addFavorite(widget.recipe.toMeal());
      } else {
        _favoriteService.removeFromFavorites(widget.recipe.mealId);
      }
    });
  }

  void onMealStateChanged() {
    setState(() {
      widget.isFavorite = _favoriteService.isInFavorites(widget.recipe.mealId);
    });
  }

  @override
  void initState() {
    super.initState();
    _favoriteService.addMealListener(widget.recipe.mealId, onMealStateChanged);
  }

  @override
  void dispose() {
    super.dispose();
    _favoriteService.removeMealListener(
      widget.recipe.mealId,
      onMealStateChanged,
    );
  }

  @override
  Widget build(BuildContext context) {
    return Card(
      elevation: 4,
      clipBehavior: Clip.antiAlias,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      margin: const EdgeInsets.all(12),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          AspectRatio(
            aspectRatio: 16 / 9,
            child: Image.network(widget.recipe.imgurl, fit: BoxFit.cover),
          ),
          Padding(
            padding: const EdgeInsets.all(12.0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Wrap(
                  alignment: WrapAlignment.spaceBetween,
                  crossAxisAlignment: WrapCrossAlignment.center,
                  spacing: 8.0,
                  children: [
                    Text(
                      widget.recipe.name,
                      style: const TextStyle(
                        fontSize: 30,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    IconButton(
                      onPressed: _toggleFavorite,
                      icon: Icon(
                        widget.isFavorite
                            ? Icons.favorite
                            : Icons.favorite_border,
                        color: widget.isFavorite ? Colors.red : Colors.brown,
                      ),
                      iconSize: 35,
                    ),
                  ],
                ),

                const SizedBox(height: 6),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      "${widget.recipe.ingredients.length} ingredients",
                      style: TextStyle(color: Colors.grey[700], fontSize: 20),
                    ),
                    IconButton(
                      icon: Icon(
                        _showIngredients
                            ? Icons.expand_less
                            : Icons.expand_more,
                        color: Colors.grey[700],
                      ),
                      onPressed: () {
                        setState(() {
                          _showIngredients = !_showIngredients;
                        });
                      },
                    ),
                  ],
                ),
                if (_showIngredients)
                  Container(
                    padding: const EdgeInsets.all(12),
                    margin: const EdgeInsets.only(top: 8, bottom: 12),
                    decoration: BoxDecoration(
                      color: Colors.grey[100],
                      borderRadius: BorderRadius.circular(8),
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: widget.recipe.ingredients.map((ingredient) {
                        return Padding(
                          padding: const EdgeInsets.symmetric(vertical: 4),
                          child: Row(
                            children: [
                              const Icon(
                                Icons.circle,
                                size: 8,
                                color: Colors.brown,
                              ),
                              const SizedBox(width: 8),
                              Expanded(
                                child: Text(
                                  "${ingredient.measure} ${ingredient.name}",
                                  style: const TextStyle(fontSize: 16),
                                ),
                              ),
                            ],
                          ),
                        );
                      }).toList(),
                    ),
                  ),
                const SizedBox(height: 12),
                Text(
                  widget.recipe.instructions,
                  style: const TextStyle(fontSize: 20),
                ),
                if (widget.recipe.youtubeLink != null)
                  Align(
                    alignment: Alignment.centerRight,
                    child: TextButton(
                      child: const Text(
                        "Click here to watch it on YouTube",
                        style: TextStyle(fontSize: 20),
                      ),
                      onPressed: () =>
                          _launchYoutube(widget.recipe.youtubeLink!),
                    ),
                  ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
