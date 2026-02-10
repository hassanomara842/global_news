import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../models/news_response.dart';
import '../core/theme_provider.dart';
import '../screens/news_details_screen.dart';

class NewsWidget extends StatelessWidget {
  final News news;

  const NewsWidget({super.key, required this.news});

  @override
  Widget build(BuildContext context) {
    var themeProvider = Provider.of<ThemeProvider>(context);
    bool isDarkMode = themeProvider.isDarkMode;

    return InkWell(
      onTap: () => _showNewsDetails(context, isDarkMode),
      borderRadius: BorderRadius.circular(16),
      child: Container(
        margin: const EdgeInsets.symmetric(vertical: 10.0, horizontal: 16.0),
        padding: const EdgeInsets.all(12.0),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(16),
          border: Border.all(
            color: isDarkMode ? Colors.white : Colors.black,
            width: 1,
          ),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            ClipRRect(
              borderRadius: BorderRadius.circular(12),
              child: news.urlToImage != null && news.urlToImage!.isNotEmpty
                  ? Image.network(
                      news.urlToImage!,
                      height: 200,
                      width: double.infinity,
                      fit: BoxFit.cover,
                      errorBuilder: (context, error, stackTrace) =>
                          _buildPlaceholderImage(isDarkMode),
                    )
                  : _buildPlaceholderImage(isDarkMode),
            ),
            const SizedBox(height: 12),
            Text(
              news.title ?? '',
              maxLines: 2,
              overflow: TextOverflow.ellipsis,
              style: TextStyle(
                color: isDarkMode ? Colors.white : Colors.black,
                fontSize: 18,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 12),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Expanded(
                  child: Text(
                    'By : ${news.author ?? 'Unknown'}',
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: TextStyle(
                      color: isDarkMode ? Colors.white60 : Colors.black54,
                      fontSize: 13,
                    ),
                  ),
                ),
                Text(
                  news.publishedAt?.substring(0, 10) ?? '',
                  style: TextStyle(
                    color: isDarkMode ? Colors.white60 : Colors.black54,
                    fontSize: 13,
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  void _showNewsDetails(BuildContext context, bool isDarkMode) {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (context) {
        return Container(
          margin: const EdgeInsets.all(16),
          padding: const EdgeInsets.all(16),
          decoration: BoxDecoration(
            color: isDarkMode ? const Color(0xFF171717) : Colors.white,
            borderRadius: BorderRadius.circular(24),
          ),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              ClipRRect(
                borderRadius: BorderRadius.circular(12),
                child: news.urlToImage != null && news.urlToImage!.isNotEmpty
                    ? Image.network(news.urlToImage!, fit: BoxFit.cover)
                    : _buildPlaceholderImage(isDarkMode),
              ),
              const SizedBox(height: 16),
              Text(
                news.content ?? news.description ?? 'No content available',
                style: TextStyle(
                  color: isDarkMode ? Colors.white : Colors.black,
                  fontSize: 16,
                ),
              ),
              const SizedBox(height: 24),
              Center(
                child: ElevatedButton(
                  onPressed: () {
                    Navigator.pop(context); // إغلاق الـ Bottom Sheet
                    if (news.url != null && news.url!.isNotEmpty) {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (context) => NewsDetailsScreen(
                            url: news.url!,
                            title: news.title ?? 'Full Article',
                          ),
                        ),
                      );
                    }
                  },
                  style: ElevatedButton.styleFrom(
                    backgroundColor: isDarkMode ? Colors.white : Colors.black,
                    foregroundColor: isDarkMode ? Colors.black : Colors.white,
                    minimumSize: const Size(double.infinity, 55),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(15),
                    ),
                  ),
                  child: const Text(
                    'View Full Article',
                    style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                  ),
                ),
              ),
            ],
          ),
        );
      },
    );
  }

  Widget _buildPlaceholderImage(bool isDarkMode) {
    return Container(
      height: 200,
      width: double.infinity,
      color: isDarkMode ? Colors.grey[800] : Colors.grey[300],
      child: Icon(
        Icons.broken_image_outlined,
        size: 50,
        color: isDarkMode ? Colors.white24 : Colors.black26,
      ),
    );
  }
}
