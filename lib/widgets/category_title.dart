import 'package:flutter/material.dart';

class CategoryTitle extends StatelessWidget {
  final String title;
  final bool isImageLeft;
  final bool isDarkMode;

  const CategoryTitle({
    super.key,
    required this.title,
    required this.isImageLeft,
    required this.isDarkMode,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.only(
        right: isImageLeft ? 20 : 0,
        left: isImageLeft ? 0 : 20,
      ),
      child: Text(
        title,
        style: TextStyle(
          fontSize: 28,
          fontWeight: FontWeight.w600,
          // تغيير لون الخط بناءً على حالة الثيم
          color: isDarkMode ? Colors.black : Colors.white,
        ),
      ),
    );
  }
}
