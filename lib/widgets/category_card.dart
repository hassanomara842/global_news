import 'package:flutter/material.dart';
import '../screens/category_details.dart';
import 'category_title.dart';
import 'view_all_button.dart';

class CategoryModel {
  final String title;
  final String imageLight;
  final String imageDark;

  CategoryModel({
    required this.title,
    required this.imageLight,
    required this.imageDark,
  });
}

class CategoryCard extends StatelessWidget {
  final CategoryModel category;
  final bool isImageLeft;
  final bool isDarkMode;

  const CategoryCard({
    super.key,
    required this.category,
    required this.isImageLeft,
    required this.isDarkMode,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 180,
      width: double.infinity,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(24),
        image: DecorationImage(
          image: AssetImage(isDarkMode ? category.imageLight : category.imageDark),
          fit: BoxFit.cover,
        ),
      ),
      child: Padding(
        padding: EdgeInsets.fromLTRB(
          isImageLeft ? 20 : 10,
          20,
          isImageLeft ? 10 : 20,
          17,
        ),
        child: Column(
          crossAxisAlignment: isImageLeft ? CrossAxisAlignment.end : CrossAxisAlignment.start,
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            CategoryTitle(
              title: category.title,
              isImageLeft: isImageLeft,
              isDarkMode: isDarkMode,
            ),
            ViewAllButton(
              isImageLeft: isImageLeft,
              isDarkMode: isDarkMode,
              onPressed: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) => CategoryDetails(categoryTitle: category.title),
                  ),
                );
              },
            ),
          ],
        ),
      ),
    );
  }
}
