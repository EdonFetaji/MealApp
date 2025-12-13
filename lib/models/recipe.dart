import 'package:lab_2_mis/models/ingredient.dart';
import 'package:lab_2_mis/models/meal.dart';

class Recipe {
  int mealId;
  String name;
  String imgurl;
  String instructions;
  List<Ingredient> ingredients;
  String? youtubeLink;

  Recipe(
    this.mealId,
    this.name,
    this.imgurl,
    this.instructions,
    this.ingredients,
    this.youtubeLink,
  );

  factory Recipe.fromJson(Map<String, dynamic> data) {
    List<Ingredient> ingredients = [];

    int i = 1;
    String base = "strIngredient";
    String key = base + i.toString();
    while (data.containsKey(key)) {
      if (data[key] == "") break;

      ingredients.add(
        Ingredient(name: data[key], measure: data["strMeasure$i"]),
      );
      i++;
      key = base + i.toString();
    }
    return Recipe(
      int.parse(data["idMeal"]),
      data["strMeal"],
      data["strMealThumb"],
      data["strInstructions"],
      ingredients,
      data["strYoutube"],
    );
  }

  Meal toMeal() {
    return Meal(id: mealId, name: name, imgurl: imgurl);
  }
}
