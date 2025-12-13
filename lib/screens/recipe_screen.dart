import 'package:flutter/material.dart';
import 'package:lab_2_mis/models/recipe.dart';
import 'package:lab_2_mis/services/api_service.dart';
import 'package:lab_2_mis/widgets/recipe_card.dart';
// import 'package:url_launcher/url_launcher.dart'; // For launching YouTube links

class RecipeScreen extends StatefulWidget {
  final int mealId;
  bool isFavorite;

  RecipeScreen(this.mealId, this.isFavorite);

  @override
  State<RecipeScreen> createState() => _RecipeState();
}

class _RecipeState extends State<RecipeScreen> {
  bool _isLoading = true;
  final ApiService _apiService = ApiService();
  Recipe? recipe;

  @override
  void initState() {
    super.initState();
    _loadRecipe(widget.mealId);
  }

  Future<void> _loadRecipe([int? mealId]) async {
    setState(() {
      _isLoading = true;
    });

    try {
      final fetchedRecipe = await _apiService.fetchRecipe(mealId);
      setState(() {
        recipe = fetchedRecipe;
        _isLoading = false;
      });
    } catch (e) {
      setState(() {
        _isLoading = false;
        recipe = null;
      });
      print("Error fetching recipe: $e");
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: const Color.fromRGBO(84, 39, 23, 1.0),
        title: const Text(
          "Recipe",
          style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold),
        ),
        actions: [
          IconButton(
            icon: const Icon(Icons.casino, color: Colors.white),
            onPressed: () {
              _loadRecipe(null);
            },
          ),
        ],
      ),
      body: _isLoading
          ? const Center(child: CircularProgressIndicator())
          : recipe == null
          ? const Center(child: Text("Failed to load recipe"))
          : SingleChildScrollView(
              child: RecipeCard(recipe!, widget.isFavorite),
            ),
    );
  }
}
