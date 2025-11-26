  import 'dart:convert';
  import 'package:lab_2_mis/models/category.dart';
  import 'package:http/http.dart' as http;
  import 'package:lab_2_mis/models/meal.dart';
  import 'package:lab_2_mis/models/recipe.dart';

  class ApiService {
    Future<List<Category>> fetchCategories() async {
      List<Category> categories = [];

      final detailResponse = await http.get(
        Uri.parse("https://www.themealdb.com/api/json/v1/1/categories.php"),
      );

      if (detailResponse.statusCode == 200) {
        final detailData =
            json.decode(detailResponse.body) as Map<String, dynamic>;
        final categoryData = detailData["categories"] as List<dynamic>;
        categoryData.forEach(
          (element) => categories.add(Category.fromJson(element)),
        );
      }
      return categories;
    }

    Future<List<Meal>> fetchMealsByCategory(String category) async {
      List<Meal> meals = [];

      final detailResponse = await http.get(
        Uri.parse(
          'https://www.themealdb.com/api/json/v1/1/filter.php?c=$category',
        ),
      );

      if (detailResponse.statusCode == 200) {
        try {
          final detailData =
              json.decode(detailResponse.body) as Map<String, dynamic>;
          final categoryData = detailData["meals"] as List<dynamic>;
          categoryData.forEach((element) => meals.add(Meal.fromJson(element)));
        } catch (e) {
          print('API ERROR: $e');
          rethrow;
        }
      }
      return meals;
    }

    Future<List<Meal>> fetchMealsByName(String mealName) async {
      List<Meal> meals = [];

      final detailResponse = await http.get(
        Uri.parse(
          'https://www.themealdb.com/api/json/v1/1/search.php?s=$mealName',
        ),
      );

      if (detailResponse.statusCode == 200) {
        final detailData =
            json.decode(detailResponse.body) as Map<String, dynamic>;
        final categoryData = detailData["meals"] as List<dynamic>;
        categoryData.forEach((element) => meals.add(Meal.fromJson(element)));
      }
      return meals;
    }

    Future<Recipe> fetchRecipe(int? mealId) async {
      String uri = (mealId != null)
          ? 'https://www.themealdb.com/api/json/v1/1/lookup.php?i=$mealId'
          : 'https://www.themealdb.com/api/json/v1/1/random.php';

      final detailResponse = await http.get(Uri.parse(uri));

      if (detailResponse.statusCode == 200) {
        final detailData =
            json.decode(detailResponse.body) as Map<String, dynamic>;
        final categoryData = detailData["meals"] as List<dynamic>;
        return Recipe.fromJson(categoryData[0]);
      } else {
        throw Exception(
          "Recipe for the meal with id: $mealId could not be found !",
        );
      }
    }
  }
