import 'package:flutter/material.dart';

class ViewAllButton extends StatelessWidget {
  final bool isImageLeft;
  final bool isDarkMode; 
  final VoidCallback? onPressed;

  const ViewAllButton({
    super.key,
    required this.isImageLeft,
    required this.isDarkMode,
    this.onPressed,
  });

  @override
  Widget build(BuildContext context) {
    var width = MediaQuery.of(context).size.width;
    var height = MediaQuery.of(context).size.height;

    return GestureDetector(
      onTap: onPressed,
      child: Container(
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(84),
          color: const Color(0xFF797979),
        ),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          textDirection: isImageLeft ? TextDirection.ltr : TextDirection.rtl,
          children: [
            Padding(
              padding: EdgeInsets.symmetric(
                horizontal: width * 0.03,
                vertical: height * 0.02,
              ),
              child: Text(
                'View All',
                style: Theme.of(context).textTheme.headlineMedium?.copyWith(
                      color: isDarkMode ? Colors.white : Colors.black,
                      fontSize: 24,
                      fontWeight: FontWeight.w500,
                    ),
              ),
            ),
            CircleAvatar(
              radius: 30,
              // الدائرة بيضاء في اللايت مود وسوداء في الدارك مود
              backgroundColor: isDarkMode ? const Color(0xFF171717) : Colors.white,
              child: Icon(
                isImageLeft ? Icons.arrow_forward_ios_outlined : Icons.arrow_back_ios,
                // السهم أسود في اللايت مود ليظهر فوق الدائرة البيضاء
                color: isDarkMode ? Colors.white : Colors.black,
                size: 20,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
