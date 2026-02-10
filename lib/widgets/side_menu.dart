import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../core/theme_provider.dart';

class SideMenu extends StatelessWidget {
  const SideMenu({super.key});

  @override
  Widget build(BuildContext context) {
    var themeProvider = Provider.of<ThemeProvider>(context);
    const Color darkBgColor = Color(0xFF171717);
    const Color contentColor = Colors.white;

    return Drawer(
      backgroundColor: darkBgColor,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            width: double.infinity,
            height: 180,
            color: Colors.white,
            child: const Center(
              child: Text(
                'News App',
                style: TextStyle(
                  color: Colors.black,
                  fontSize: 24,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
          ),
          const SizedBox(height: 20),
          ListTile(
            leading: const Icon(Icons.home_outlined, color: contentColor, size: 30),
            title: const Text(
              'Go To Home',
              style: TextStyle(
                color: contentColor,
                fontSize: 20,
                fontWeight: FontWeight.bold,
              ),
            ),
            onTap: () => Navigator.pop(context),
          ),
          const Padding(
            padding: EdgeInsets.symmetric(horizontal: 20),
            child: Divider(color: contentColor, thickness: 1),
          ),
          const SizedBox(height: 10),
          _buildDropdownSection(
            context,
            icon: Icons.palette_outlined,
            label: 'Theme',
            value: themeProvider.themeMode == ThemeMode.dark ? 'Dark' : 'Light',
            onTap: () {
              _showThemeBottomSheet(context, themeProvider);
            },
          ),
          const Padding(
            padding: EdgeInsets.symmetric(horizontal: 20),
            child: Divider(color: contentColor, thickness: 1),
          ),
          const SizedBox(height: 10),
          _buildDropdownSection(
            context,
            icon: Icons.language,
            label: 'Language',
            value: themeProvider.currentLanguage == 'en' ? 'English' : 'Arabic',
            onTap: () {
              _showLanguageBottomSheet(context, themeProvider);
            },
          ),
        ],
      ),
    );
  }

  void _showThemeBottomSheet(BuildContext context, ThemeProvider themeProvider) {
    showModalBottomSheet(
      context: context,
      backgroundColor: const Color(0xFF171717),
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
      ),
      builder: (context) {
        return Container(
          padding: const EdgeInsets.all(24),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              _buildBottomSheetItem(
                context,
                'Dark',
                themeProvider.themeMode == ThemeMode.dark,
                onTap: () {
                  themeProvider.changeTheme(ThemeMode.dark);
                  Navigator.pop(context);
                },
              ),
              const SizedBox(height: 24),
              _buildBottomSheetItem(
                context,
                'Light',
                themeProvider.themeMode == ThemeMode.light,
                onTap: () {
                  themeProvider.changeTheme(ThemeMode.light);
                  Navigator.pop(context);
                },
              ),
            ],
          ),
        );
      },
    );
  }

  void _showLanguageBottomSheet(BuildContext context, ThemeProvider themeProvider) {
    showModalBottomSheet(
      context: context,
      backgroundColor: const Color(0xFF171717),
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
      ),
      builder: (context) {
        return Container(
          padding: const EdgeInsets.all(24),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              _buildBottomSheetItem(
                context,
                'English',
                themeProvider.currentLanguage == 'en',
                onTap: () {
                  themeProvider.changeLanguage('en');
                  Navigator.pop(context);
                },
              ),
              const SizedBox(height: 24),
              _buildBottomSheetItem(
                context,
                'Arabic',
                themeProvider.currentLanguage == 'ar',
                onTap: () {
                  themeProvider.changeLanguage('ar');
                  Navigator.pop(context);
                },
              ),
            ],
          ),
        );
      },
    );
  }

  Widget _buildBottomSheetItem(BuildContext context, String text, bool isSelected,
      {required VoidCallback onTap}) {
    return InkWell(
      onTap: onTap,
      child: Padding(
        padding: const EdgeInsets.symmetric(vertical: 8.0),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text(
              text,
              style: TextStyle(
                color: isSelected ? Colors.white : Colors.white70,
                fontSize: 22,
                fontWeight: isSelected ? FontWeight.bold : FontWeight.normal,
              ),
            ),
            if (isSelected) const Icon(Icons.check, color: Colors.white, size: 28),
          ],
        ),
      ),
    );
  }

  Widget _buildDropdownSection(BuildContext context,
      {required IconData icon,
      required String label,
      required String value,
      required VoidCallback onTap}) {
    const Color contentColor = Colors.white;
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Icon(icon, color: contentColor, size: 28),
              const SizedBox(width: 10),
              Text(
                label,
                style: const TextStyle(
                  color: contentColor,
                  fontSize: 20,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ],
          ),
          const SizedBox(height: 15),
          GestureDetector(
            onTap: onTap,
            child: Container(
              width: double.infinity,
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
              decoration: BoxDecoration(
                border: Border.all(color: Colors.white, width: 2),
                borderRadius: BorderRadius.circular(15),
              ),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    value,
                    style: const TextStyle(
                      color: contentColor,
                      fontSize: 18,
                    ),
                  ),
                  const Icon(Icons.arrow_drop_down, color: Colors.white, size: 30),
                ],
              ),
            ),
          ),
          const SizedBox(height: 10),
        ],
      ),
    );
  }
}
