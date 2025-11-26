import 'package:flutter/material.dart';
import 'package:lab_2_mis/models/meal.dart';
import 'package:lab_2_mis/services/api_service.dart';
import 'package:lab_2_mis/widgets/meal_card.dart';

class MealScreen extends StatefulWidget {
  final String name;

  MealScreen(this.name);

  @override
  State<StatefulWidget> createState() {
    return _MealState(name);
  }
}

class _MealState extends State<MealScreen> {
  List<Meal> meals = [];
  List<Meal> _filtered_meals = [];

  String name;
  bool _isLoading = true;
  final ApiService _apiService = ApiService();
  final TextEditingController _searchController = TextEditingController();

  _MealState(this.name);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Color.fromRGBO(84, 39, 23, 100),
        title: Text("Meals",
            style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold)),
        animateColor: true,
        primary: true,

      ),
      body: _isLoading
          ? const Center(child: CircularProgressIndicator())
          : Column(
        children: [
          Padding(
            padding: EdgeInsets.all(16),
            child: TextField(
              controller: _searchController,
              decoration: InputDecoration(
                hintText: "Search Meals by name",
                prefixIcon: const Icon(Icons.search),
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(10),
                ),
              ),
              onChanged: (value) {
                searchMeals(value);
              },
            ),
          ),
          Expanded(
            child: GridView.builder(
              gridDelegate:
              const SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 2,
                crossAxisSpacing: 10,
                mainAxisSpacing: 10,
              ),
              itemCount: _filtered_meals.length,
              itemBuilder: (context, idx) {
                return MealCard(_filtered_meals[idx]);
              },
            ),
          ),
        ],
      ),
    );
  }

  @override
  void initState() {
    super.initState();
    _loadMeals(widget.name);
  }

  Future<void> _loadMeals(String categoryName) async {
    List<Meal> fetched = await _apiService.fetchMealsByCategory(categoryName);
    setState(() {
      _filtered_meals = fetched;
      _isLoading = false;
    });
  }

  Future<void> searchMeals(String query) async {
    query = query.toLowerCase();
    List<Meal> fetched = meals;
    if (query.isNotEmpty) {
      fetched = await _apiService.fetchMealsByName(query);
    }
    setState(() {
      _filtered_meals=fetched;
      _isLoading = false;
    });
  }
}
