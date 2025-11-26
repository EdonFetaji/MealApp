class Meal {
  int id;
  String name;
  String imgurl;

  Meal({required this.id, required this.name, required this.imgurl});

  Meal.fromJson(Map<String, dynamic> data)
    : id = int.parse(data["idMeal"]),
      name = data["strMeal"],
      imgurl = data["strMealThumb"];
}
