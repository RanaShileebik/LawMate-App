import 'package:flutter/material.dart';
import 'constants.dart';

class OnboardingPage1 extends StatelessWidget {
  const OnboardingPage1({super.key});

  @override
  Widget build(BuildContext context) {
    // Custom text style for the "LAWmate" logo (mimicking a serif font)
    final TextStyle logoStyle = const TextStyle(
      fontFamily: 'Georgia', 
      fontSize: 28,
      fontWeight: FontWeight.w400,
      letterSpacing: 3,
      color: kPrimaryColor,
    );
    
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 40.0, vertical: 80),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          // Logo
          Align(
            alignment: Alignment.topCenter,
            child: Text('LAWmate', style: logoStyle),
          ),
          const SizedBox(height: 60),

          // Main Title
          const Text(
            'For consumers',
            textAlign: TextAlign.center,
            style: TextStyle(
              fontSize: 32,
              fontWeight: FontWeight.bold,
              color: kPrimaryColor,
            ),
          ),
          const SizedBox(height: 40),

          // Illustration
          Icon(
            Icons.people_outline,
            size: 150,
            color: kPrimaryColor.withOpacity(0.7),
          ),
          const SizedBox(height: 40),

          // Description
          Text(
            'Say goodbye to costly legal fees, long waits, and confusing legal texts.',
            textAlign: TextAlign.center,
            style: TextStyle(
              fontSize: 18,
              height: 1.5,
              color: Colors.grey.shade700,
            ),
          ),
        ],
      ),
    );
  }
}
