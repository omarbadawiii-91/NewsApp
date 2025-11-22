import 'package:flutter/material.dart';
import 'package:news_app/screen_of_row/Business.dart';
import 'package:news_app/screens/category/category_of_widgt.dart';
import 'package:news_app/screens/category/item_of_category.dart';

class Upscreen extends StatelessWidget {
  Upscreen({super.key});

  @override
  Widget build(BuildContext context) {
    List<ItemOfCategory> category = [
      ItemOfCategory(image: 'assets/business.avif', categoryName: 'Business'),
      ItemOfCategory(image: 'assets/general.avif', categoryName: 'General'),
      ItemOfCategory(image: 'assets/health.avif', categoryName: 'Health'),
      ItemOfCategory(image: 'assets/science.avif', categoryName: 'Science'),
      ItemOfCategory(image: 'assets/sports.avif', categoryName: 'Sports'),
      ItemOfCategory(
        image: 'assets/technology.jpeg',
        categoryName: 'Technology',
      ),
    ];

    return SizedBox(
      width: MediaQuery.of(context).size.width,
      height: 120,
      child: ListView.builder(
        scrollDirection: Axis.horizontal,
        itemCount: category.length,
        itemBuilder: (context, index) => Padding(
          padding: const EdgeInsets.only(right: 8),
          child: CategoryOfWidgt(itemOfCategory: category[index]),
        ),
      ),
    );
  }
}
