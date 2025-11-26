import 'package:lab_2_mis/models/ingredient.dart';

class Recipe {
  String name;
  String imgurl;
  String instructions;
  List<Ingredient> ingredients;
  String? youtubeLink;

  Recipe(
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
      data["strMeal"],
      data["strMealThumb"],
      data["strInstructions"],
      ingredients,
      data["strYoutube"],
    );
  }
}
