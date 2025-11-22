import 'package:flutter/material.dart';
import 'package:news_app/screen_of_row/Business.dart';
import 'package:news_app/screen_of_row/Genral.dart';
import 'package:news_app/screen_of_row/Health.dart';
import 'package:news_app/screen_of_row/Science.dart';
import 'package:news_app/screen_of_row/Sports.dart';
import 'package:news_app/screen_of_row/Technology.dart';
import 'package:news_app/screens/category/item_of_category.dart';

class CategoryOfWidgt extends StatelessWidget {
  final ItemOfCategory itemOfCategory;

  CategoryOfWidgt({super.key, required this.itemOfCategory});
  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: () {
        if (itemOfCategory.categoryName == 'Business') {
          Navigator.push(
            context,
            MaterialPageRoute(builder: (context) => Business()),
          );
        } 
         else if (itemOfCategory.categoryName == 'General') {
          Navigator.push(
            context,
            MaterialPageRoute(builder: (context) => Genral()),
          );
        } else if (itemOfCategory.categoryName == 'Health') {
          Navigator.push(
            context,
            MaterialPageRoute(builder: (context) => Health()),
          );
        } else if (itemOfCategory.categoryName == 'Science') {
          Navigator.push(
            context,
            MaterialPageRoute(builder: (context) => Science()),
          );
        } else if (itemOfCategory.categoryName == 'Sports') {
          Navigator.push(
            context,
            MaterialPageRoute(builder: (context) => Sports()),
          );
        } else if (itemOfCategory.categoryName == 'Technology') {
          Navigator.push(
            context,
            MaterialPageRoute(builder: (context) => Technology()),
          );}
      },
      child: Container(
        height: 120,
        width: 200,
        child: Center(
          child: Text(
            itemOfCategory.categoryName,
            style: TextStyle(
              color: Colors.white,
              fontSize: 20,
              fontWeight: FontWeight.bold,
            ),
          ),
        ),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(10),
          image: DecorationImage(
            image: AssetImage(itemOfCategory.image),
            fit: BoxFit.cover,
          ),
        ),
      ),
    );
  }
}
