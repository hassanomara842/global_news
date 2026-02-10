import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../api/api_manager.dart';
import '../core/theme_provider.dart';
import '../models/source_response.dart';
import '../models/news_response.dart';
import '../widgets/news_widget.dart';
import '../widgets/main_loading_widget.dart';
import '../widgets/main_error_widget.dart';

class SourcesTab extends StatefulWidget {
  final List<Source> sourcesList;

  const SourcesTab({super.key, required this.sourcesList});

  @override
  State<SourcesTab> createState() => _SourcesTabState();
}

class _SourcesTabState extends State<SourcesTab> {
  int selectedIndex = 0;
  // مخزن لحفظ الطلبات السابقة وعدم تكرارها
  final Map<String, Future<NewsResponse>> _newsFutures = {};

  Future<NewsResponse> _getNews(String sourceId) {
    if (!_newsFutures.containsKey(sourceId)) {
      _newsFutures[sourceId] = ApiManager.getNewsBySourceId(sourceId);
    }
    return _newsFutures[sourceId]!;
  }

  @override
  Widget build(BuildContext context) {
    var themeProvider = Provider.of<ThemeProvider>(context);
    bool isDarkMode = themeProvider.isDarkMode;

    return DefaultTabController(
      length: widget.sourcesList.length,
      child: Column(
        children: [
          TabBar(
            onTap: (index) {
              setState(() {
                selectedIndex = index;
              });
            },
            isScrollable: true,
            tabAlignment: TabAlignment.start,
            indicatorColor: isDarkMode ? Colors.white : Colors.black,
            indicatorSize: TabBarIndicatorSize.label,
            dividerColor: Colors.transparent,
            tabs: widget.sourcesList.map((source) {
              int index = widget.sourcesList.indexOf(source);
              return Tab(
                child: Text(
                  source.name ?? "",
                  style: TextStyle(
                    color: selectedIndex == index
                        ? (isDarkMode ? Colors.white : Colors.black)
                        : (isDarkMode ? Colors.white70 : Colors.black54),
                    fontSize: 18,
                    fontWeight: selectedIndex == index ? FontWeight.bold : FontWeight.normal,
                  ),
                ),
              );
            }).toList(),
          ),
          const SizedBox(height: 12),
          Expanded(
            child: TabBarView(
              children: widget.sourcesList.map((source) {
                return FutureBuilder<NewsResponse>(
                  future: _getNews(source.id ?? ""), // استخدام التخزين المؤقت
                  builder: (context, snapshot) {
                    if (snapshot.connectionState == ConnectionState.waiting) {
                      return const MainLoadingWidget();
                    } else if (snapshot.hasError) {
                      return MainErrorWidget(
                        error: 'Something went wrong',
                        onRetry: () {
                          setState(() {
                            _newsFutures.remove(source.id);
                          });
                        },
                      );
                    }

                    if (snapshot.data?.status != 'ok') {
                      return MainErrorWidget(
                        error: snapshot.data?.message,
                        onRetry: () {
                          setState(() {
                            _newsFutures.remove(source.id);
                          });
                        },
                      );
                    }

                    var newsList = snapshot.data?.articles ?? [];
                    return ListView.builder(
                      itemCount: newsList.length,
                      physics: const BouncingScrollPhysics(),
                      itemBuilder: (context, index) {
                        return NewsWidget(news: newsList[index]);
                      },
                    );
                  },
                );
              }).toList(),
            ),
          ),
        ],
      ),
    );
  }
}
