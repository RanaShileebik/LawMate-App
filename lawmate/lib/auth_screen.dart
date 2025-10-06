import 'package:flutter/material.dart';
import 'home_screen.dart'; // Navigates to the home screen
import 'constants.dart'; // Import constants

// =========================================================================
// 1. LOGIN / SIGN UP FORM SCREEN
// =========================================================================

class LoginForm extends StatefulWidget {
  const LoginForm({super.key});

  @override
  State<LoginForm> createState() => _LoginFormState();
}

class _LoginFormState extends State<LoginForm> {
  bool _isPasswordVisible = false;
  final GlobalKey<FormState> _formKey = GlobalKey<FormState>();

  // Custom text style for the "LAWmate" logo (mimicking a serif font)
  final TextStyle _logoStyle = const TextStyle(
    fontFamily: 'Georgia', // A standard serif font similar to the image
    fontSize: 28,
    fontWeight: FontWeight.w400,
    letterSpacing: 3,
    color: kPrimaryColor,
  );

  // Input field decoration style
  InputDecoration _inputDecoration(String labelText, {Widget? suffixIcon}) {
    return InputDecoration(
      labelText: labelText,
      floatingLabelBehavior: FloatingLabelBehavior.never,
      filled: true,
      fillColor: Colors.white,
      contentPadding: const EdgeInsets.symmetric(horizontal: 20.0, vertical: 18.0),
      suffixIcon: suffixIcon,
      labelStyle: const TextStyle(color: Colors.grey, fontSize: 16),
      border: OutlineInputBorder(
        borderRadius: BorderRadius.circular(12.0),
        borderSide: BorderSide.none, // Hide the border for a cleaner look
      ),
      focusedBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(12.0),
        borderSide: const BorderSide(color: Color(0xFFD3D3D3), width: 1.5),
      ),
    );
  }

  void _handleSignUp() {
    if (_formKey.currentState!.validate()) {
      // Simulate sign up and navigate to the Home screen
      Navigator.of(context).pushReplacement(
        MaterialPageRoute(
          builder: (context) => const HomeScreen(),
        ),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: kBackgroundColor,
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(32.0),
          child: Form(
            key: _formKey,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: <Widget>[
                // 1. Logo/Title
                const SizedBox(height: 40),
                Center(
                  child: Text(
                    'LAWmate',
                    style: _logoStyle,
                  ),
                ),
                const SizedBox(height: 60),

                // 2. Full Name Field
                TextFormField(
                  decoration: _inputDecoration('Enter full name'),
                ),
                const SizedBox(height: 25),

                // 3. Email Field
                TextFormField(
                  keyboardType: TextInputType.emailAddress,
                  decoration: _inputDecoration('Enter email'),
                ),
                const SizedBox(height: 25),

                // 4. Password Field
                TextFormField(
                  obscureText: !_isPasswordVisible,
                  decoration: _inputDecoration(
                    'Enter password',
                    suffixIcon: IconButton(
                      icon: Icon(
                        _isPasswordVisible
                            ? Icons.visibility_off_outlined
                            : Icons.visibility_outlined,
                        color: Colors.grey.shade600,
                      ),
                      onPressed: () {
                        setState(() {
                          _isPasswordVisible = !_isPasswordVisible;
                        });
                      },
                    ),
                  ),
                ),
                const SizedBox(height: 40),

                // 5. Sign Up Button (Primary)
                ElevatedButton(
                  onPressed: _handleSignUp,
                  style: ElevatedButton.styleFrom(
                    backgroundColor: kPrimaryColor,
                    foregroundColor: Colors.white,
                    padding: const EdgeInsets.symmetric(vertical: 16),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),
                    elevation: 5,
                  ),
                  child: const Text(
                    'Sign Up',
                    style: TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
                const SizedBox(height: 20),

                // 6. "or" Divider
                const Center(
                  child: Text(
                    'or',
                    style: TextStyle(color: Colors.grey, fontSize: 16),
                  ),
                ),
                const SizedBox(height: 20),

                // 7. Sign in with Google Button (Secondary)
                ElevatedButton.icon(
                  onPressed: () {
                    // Handle Google sign-in
                    print('Sign in with Google pressed');
                  },
                  icon: const Icon(
                    Icons.home_outlined, // Placeholder for Google icon
                    color: kPrimaryColor,
                  ),
                  label: const Text(
                    'Sign in with Google',
                    style: TextStyle(
                      fontSize: 16,
                      color: kPrimaryColor,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.white,
                    foregroundColor: kPrimaryColor,
                    padding: const EdgeInsets.symmetric(vertical: 16),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12),
                      side: const BorderSide(color: Color(0xFFE0E0E0)),
                    ),
                    elevation: 1,
                  ),
                ),
                const SizedBox(height: 60),

                // 8. Footer Text/Link
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: <Widget>[
                    const Text(
                      'Already have an account? ',
                      style: TextStyle(color: Colors.grey),
                    ),
                    GestureDetector(
                      onTap: () {
                        // Handle navigation to the Sign In screen
                        print('Sign In link tapped');
                      },
                      child: const Text(
                        'Sign in',
                        style: TextStyle(
                          color: kPrimaryColor,
                          fontWeight: FontWeight.bold,
                          decoration: TextDecoration.underline,
                        ),
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
