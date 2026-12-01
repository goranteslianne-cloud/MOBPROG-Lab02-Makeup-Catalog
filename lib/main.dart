import 'package:flutter/material.dart';

import 'screens/catalog_page.dart';

void main() {
  runApp(const MakeupCatalogApp());
}

class MakeupCatalogApp extends StatefulWidget {
  const MakeupCatalogApp({super.key});

  @override
  State<MakeupCatalogApp> createState() => _MakeupCatalogAppState();
}

class _MakeupCatalogAppState extends State<MakeupCatalogApp> {
  bool isDark = false;

  void toggleTheme() {
    setState(() {
      isDark = !isDark;
    });
  }

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Makeup Catalog',
      themeMode: isDark ? ThemeMode.dark : ThemeMode.light,
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(
          seedColor: Colors.pink,
          brightness: Brightness.light,
        ),
        useMaterial3: true,
      ),
      darkTheme: ThemeData(
        colorScheme: ColorScheme.fromSeed(
          seedColor: Colors.pink,
          brightness: Brightness.dark,
        ),
        useMaterial3: true,
      ),
      home: CatalogPage(isDark: isDark, onToggleTheme: toggleTheme),
    );
  }
}
