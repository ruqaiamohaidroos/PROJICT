import 'package:flutter/material.dart';
import 'splash.dart';
import 'login.dart';
import 'home.dart';
import 'category.dart';
import 'product.dart';

void main() => runApp(MyApp());

class MyApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Gallery Art - معرض الفن',
      theme: ThemeData(
        primaryColor: Color(0xFF5D4037),
        scaffoldBackgroundColor: Color(0xFFFAF6F0),
        appBarTheme: AppBarTheme(
          backgroundColor: Color(0xFF5D4037),
          elevation: 0,
          centerTitle: true,
          iconTheme: IconThemeData(color: Colors.white),
        ),
        elevatedButtonTheme: ElevatedButtonThemeData(
          style: ElevatedButton.styleFrom(
            backgroundColor: Color(0xFF5D4037),
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(12),
            ),
            padding: EdgeInsets.symmetric(vertical: 16, horizontal: 32),
          ),
        ),
        fontFamily: 'Tajawal',
      ),
      home: SplashScreen(),
      routes: {
        '/login': (context) => LoginScreen(),
        '/home': (context) => HomeScreen(),
        '/category': (context) => CategoryScreen(categoryName: ''),
        '/product': (context) => ProductDetailScreen(product: null),
      },
    );
  }
}