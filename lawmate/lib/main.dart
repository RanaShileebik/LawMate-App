import 'package:flutter/material.dart';
import 'constants.dart'; // Imports the kPrimaryColor, kBackgroundColor, etc.
import 'splash_screen.dart'; // <--- FIX: This imports the new starting widget

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'LAWmate',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        // Set the primary color for elements like the main button
        colorScheme: ColorScheme.fromSwatch(
          primarySwatch: Colors.blueGrey,
        ).copyWith(
          primary: kPrimaryColor,
          secondary: kPrimaryColor,
        ),
        scaffoldBackgroundColor: kBackgroundColor, // Set the light background
        fontFamily: 'Inter', // Recommended modern font family
        useMaterial3: true,
      ),
      // App starts at the SplashScreen now.
      home: const SplashScreen(), // <--- Now correctly imported
    );
  }
}