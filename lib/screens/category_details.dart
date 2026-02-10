import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../api/api_manager.dart';
import '../models/source_response.dart';
import '../sources/sources_tab.dart';
import '../widgets/side_menu.dart';
import '../widgets/main_loading_widget.dart';
import '../widgets/main_error_widget.dart';
import '../core/theme_provider.dart';

class CategoryDetails extends StatefulWidget {
  static const String routeName = 'category_details';
  final String categoryTitle;

  const CategoryDetails({super.key, required this.categoryTitle});

  @override
  State<CategoryDetails> createState() => _CategoryDetailsState();
}

class _CategoryDetailsState extends State<CategoryDetails> {
  late Future<SourceResponse> sourcesFuture;

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    // جلب المصادر بناءً على اللغة المختارة حالياً
    var themeProvider = Provider.of<ThemeProvider>(context);
    sourcesFuture = ApiManager.getSources(themeProvider.currentLanguage);
  }

  @override
  Widget build(BuildContext context) {
    final GlobalKey<ScaffoldState> scaffoldKey = GlobalKey<ScaffoldState>();
    var themeProvider = Provider.of<ThemeProvider>(context);
    bool isDarkMode = themeProvider.isDarkMode;

    return Scaffold(
      key: scaffoldKey,
      drawer: const SideMenu(),
      appBar: AppBar(
        backgroundColor: isDarkMode ? const Color(0xFF171717) : Colors.white,
        elevation: 0,
        leading: IconButton(
          icon: Icon(Icons.menu, color: isDarkMode ? Colors.white : Colors.black),
          onPressed: () {
            scaffoldKey.currentState?.openDrawer();
          },
        ),
        title: Text(
          widget.categoryTitle,
          style: TextStyle(color: isDarkMode ? Colors.white : Colors.black),
        ),
        centerTitle: true,
        actions: [
          IconButton(
            icon: Icon(Icons.search, color: isDarkMode ? Colors.white : Colors.black),
            onPressed: () {},
          ),
        ],
      ),
      backgroundColor: isDarkMode ? const Color(0xFF121212) : Colors.white,
      body: FutureBuilder<SourceResponse>(
        future: sourcesFuture,
        builder: (context, snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting) {
            return const MainLoadingWidget();
          } else if (snapshot.hasError) {
            return MainErrorWidget(
              error: 'Something went wrong',
              onRetry: () {
                setState(() {
                  sourcesFuture = ApiManager.getSources(themeProvider.currentLanguage);
                });
              },
            );
          }

          if (snapshot.data?.status != 'ok') {
            return MainErrorWidget(
              error: snapshot.data?.message,
              onRetry: () {
                setState(() {
                  sourcesFuture = ApiManager.getSources(themeProvider.currentLanguage);
                });
              },
            );
          }

          var sourcesList = snapshot.data?.sources ?? [];
          return SourcesTab(sourcesList: sourcesList);
        },
      ),
    );
  }
}
