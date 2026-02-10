import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../core/app_assets.dart';
import '../widgets/side_menu.dart';
import '../core/theme_provider.dart';
import '../widgets/category_card.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final GlobalKey<ScaffoldState> scaffoldKey = GlobalKey<ScaffoldState>();
    var themeProvider = Provider.of<ThemeProvider>(context);
    bool isDarkMode = themeProvider.isDarkMode;

    final List<CategoryModel> categories = [
      CategoryModel(
        title: 'General',
        imageLight: AppAssets.general,
        imageDark: AppAssets.generalDark,
      ),
      CategoryModel(
        title: 'Business',
        imageLight: AppAssets.business,
        imageDark: AppAssets.businessDark,
      ),
      CategoryModel(
        title: 'Sports',
        imageLight: AppAssets.sport,
        imageDark: AppAssets.sportDark,
      ),
      CategoryModel(
        title: 'Technology',
        imageLight: AppAssets.technology,
        imageDark: AppAssets.technologyDark,
      ),
      CategoryModel(
        title: 'Entertainment',
        imageLight: AppAssets.entertainment,
        imageDark: AppAssets.entertainmentDark,
      ),
      CategoryModel(
        title: 'Health',
        imageLight: AppAssets.health,
        imageDark: AppAssets.healthDark,
      ),
      CategoryModel(
        title: 'Science',
        imageLight: AppAssets.science,
        imageDark: AppAssets.scienceDark,
      ),
    ];

    return Scaffold(
      key: scaffoldKey,
      backgroundColor: isDarkMode ? const Color(0xFF121212) : Colors.white,
      drawer: const SideMenu(),
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        leading: IconButton(
          icon: Icon(Icons.menu, color: isDarkMode ? Colors.white : Colors.black),
          onPressed: () {
            scaffoldKey.currentState?.openDrawer();
          },
        ),
        title: Text(
          'Home',
          style: TextStyle(color: isDarkMode ? Colors.white : Colors.black),
        ),
        centerTitle: true,
        actions: [
          Icon(Icons.search, color: isDarkMode ? Colors.white : Colors.black),
          const SizedBox(width: 16),
        ],
      ),
      body: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'Good Morning',
              style: TextStyle(
                color: isDarkMode ? Colors.white : Colors.black,
                fontSize: 24,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 8),
            Text(
              'Here is Some News For You',
              style: TextStyle(
                color: isDarkMode ? Colors.white : Colors.black,
                fontSize: 18,
              ),
            ),
            const SizedBox(height: 20),
            Expanded(
              child: ListView.separated(
                itemCount: categories.length,
                physics: const BouncingScrollPhysics(),
                separatorBuilder: (context, index) => const SizedBox(height: 16),
                itemBuilder: (context, index) {
                  return CategoryCard(
                    category: categories[index],
                    isImageLeft: index % 2 == 0,
                    isDarkMode: isDarkMode,
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}
