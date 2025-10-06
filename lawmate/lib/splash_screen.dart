import 'package:flutter/material.dart';
import 'dart:async';
import 'onboarding_flow.dart';

// Constants
const String kLogoAssetPath = 'assets/images/black-and-gold-minimalist-justice-scale-law-firm-logo-2.png';

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {
  @override
  void initState() {
    super.initState();
    // Start navigation after the component initializes
    _navigateToOnboarding();
  }

  void _navigateToOnboarding() {
    // FIX: Changed the delay from 10000ms (10 seconds) to 2000ms (2 seconds)
    // A 2-4 second delay is much more common and acceptable for a splash screen.
    Future.delayed(const Duration(milliseconds: 2000), () {
      if (mounted) {
        // Use pushReplacement to prevent the user from navigating back to the splash screen
        Navigator.of(context).pushReplacement(
          MaterialPageRoute(builder: (context) => const OnboardingFlow()),
        );
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Image.asset(
              kLogoAssetPath,
              width: 299,
              height: 299,
              fit: BoxFit.contain, // Changed from cover to contain for better aspect ratio fitting
            ),
            const SizedBox(height: 20),
            // Removed the extra 100-height SizedBox which was adding unnecessary space
          ],
        ),
      ),
    );
  }
}