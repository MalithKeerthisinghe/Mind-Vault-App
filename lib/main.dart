import 'package:flutter/material.dart';

import 'package:memory_click/theme/theme_provider.dart';
import 'package:provider/provider.dart';
import 'package:memory_click/pages/splash_screen.dart';

import 'pages/add_item_page.dart';
import 'pages/category_page.dart';
import 'pages/change_category_name.dart';
import 'pages/home_page.dart';
import 'pages/password_change.dart';

void main() {
  runApp(
    ChangeNotifierProvider(
      create: (context) => ThemeProvider(),
      child: const MyApp(),
    ),
  );
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,

      theme: Provider.of<ThemeProvider>(context).themeData,

      // define routes
      initialRoute: '/',
      routes: {
        '/': (context) => const SplashScreen(),
        '/home': (context) => const HomePage(),
        '/addItem': (context) => const AddItemPage(),
        '/category': (context) => const CategoryPage(),
        '/passwordChange': (context) => const ChangePasswordPage(),
        '/changeCategoryName': (context) => const ChangeCategoryNamePage(),
      },
    );
  }
}
