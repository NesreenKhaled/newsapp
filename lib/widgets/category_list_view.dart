import 'package:flutter/material.dart';
import 'package:newsapp/widgets/category_card.dart';
import 'package:newsapp/models/models.dart';

class CategoryList extends StatelessWidget {
  const CategoryList({super.key});
  final List<CategoryModel> categories = const [
    CategoryModel(name: 'technology', image: 'assets/technology.jpeg'),
    CategoryModel(name: 'health', image: 'assets/health.avif'),
    CategoryModel(name: 'sports', image: 'assets/sports.avif'),
    CategoryModel(name: 'business', image: 'assets/business.avif'),
    CategoryModel(name: 'entertainment', image: 'assets/entertaiment.avif'),
    CategoryModel(name: 'science', image: 'assets/science.avif'),
    CategoryModel(name: 'general', image: 'assets/general.avif'),
  ];
  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 85,
      child: ListView.builder(
        itemCount: categories.length,
        scrollDirection: Axis.horizontal,
        itemBuilder: (context, index) {
          return CategoryCard(category: categories[index]);
        },
      ),
    );
  }
}
