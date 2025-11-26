import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:lab_2_mis/models/category.dart';
import 'package:lab_2_mis/widgets/category_card.dart';

import '../services/api_service.dart';

class CategoriesScreen extends StatefulWidget {
  @override
  State<StatefulWidget> createState() {
    return _CategoriesState();
  }
}

class _CategoriesState extends State<CategoriesScreen> {
  final ApiService _apiService = ApiService();
  late List<Category> categories = [];
  bool _isLoading = true;
  List<Category> _filteredCategories = [];
  final TextEditingController _searchController = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Color.fromRGBO(84, 39, 23,100),
        title: Text("Categories",style: TextStyle(color: Colors.white,fontWeight: FontWeight.bold),),
      ),
      body: _isLoading
          ? const Center(child: CircularProgressIndicator())
          : Column(
              children: [
                Text(
                  "Meal Categories",
                  style: TextStyle(
                    color: Colors.black,
                    fontWeight: FontWeight.bold,
                    fontSize: 20,
                  ),
                ),
                SizedBox(height: 15),
                Padding(
                  padding: const EdgeInsets.all(12.0),
                  child: TextField(
                    controller: _searchController,
                    decoration: InputDecoration(
                      hintText: 'Search Categories by name...',
                      prefixIcon: const Icon(Icons.search),
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(10),
                      ),
                    ),
                    onChanged: (value) {
                      filterCatgories(value);
                    },
                  ),
                ),
                Expanded(
                  child: _isLoading
                      ? const Center(child: CircularProgressIndicator())
                      : ListView.builder(
                          itemCount: _filteredCategories.length,
                          itemBuilder: (context, idx) {
                            return CategoryCard(_filteredCategories[idx]);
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
    _loadCategories();
  }

  Future<void> _loadCategories() async {
    final fetched_categories = await _apiService.fetchCategories();
    setState(() {
      categories = fetched_categories;
      _filteredCategories = fetched_categories;
      _isLoading = false;
    });
  }

  void filterCatgories(String query) {
    query = query.toLowerCase();

    setState(() {
      if (query.isNotEmpty) {
        _filteredCategories = categories
            .where((element) => element.name.toLowerCase().contains(query))
            .toList();
      } else {
        _filteredCategories = categories;
        _isLoading = false;
      }
    });
  }
}
