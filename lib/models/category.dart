class Category {
  final int id;
  String name;
  String imgurl;
  String description;

  Category({
    required this.id,
    required this.name,
    required this.imgurl,
    required this.description,
  });

  Category.fromJson(Map<String, dynamic> data)
    : id = int.parse(data["idCategory"]),
      name = data["strCategory"],
      imgurl = data["strCategoryThumb"],
      description = data["strCategoryDescription"];
}
