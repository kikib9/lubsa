import 'package:flutter/material.dart';
import '../../theme/app_colors.dart';
import '../../data/auth_data.dart';
import 'signup_screen.dart';
import '../home/home_screen.dart';

class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  final TextEditingController emailController = TextEditingController();
  final TextEditingController passwordController = TextEditingController();

  bool isPasswordVisible = false;

  @override
  void dispose() {
    emailController.dispose();
    passwordController.dispose();
    super.dispose();
  }

  void _login() {
    final email = emailController.text.trim();
    final password = passwordController.text;

    if (email.isEmpty || password.isEmpty) {
      _showMessage('Please fill in all fields');
      return;
    }

    if (!RegExp(r'^[^@\s]+@[^@\s]+\.[^@\s]+$').hasMatch(email)) {
      _showMessage('Please enter a valid email address');
      return;
    }

    if (!AuthData.login(
      userEmail: email,
      userPassword: password,
    )) {
      _showMessage('Incorrect email or password');
      return;
    }

    Navigator.pushReplacement(
      context,
      MaterialPageRoute(
        builder: (context) => const HomeScreen(),
      ),
    );
  }

  void _showMessage(String message) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(message),
        backgroundColor: AppColors.deepMauve,
      ),
    );
  }

  Widget _buildInput({
    required TextEditingController controller,
    required String hint,
    required IconData icon,
    bool isPassword = false,
  }) {
    return Container(
      height: 62,
      decoration: BoxDecoration(
        color: Colors.white.withOpacity(0.78),
        borderRadius: BorderRadius.circular(22),
        border: Border.all(
          color: Colors.white.withOpacity(0.9),
          width: 1.2,
        ),
        boxShadow: [
          BoxShadow(
            color: AppColors.deepMauve.withOpacity(0.07),
            blurRadius: 15,
            offset: const Offset(0, 5),
          ),
        ],
      ),
      child: TextField(
        controller: controller,
        obscureText: isPassword && !isPasswordVisible,
        keyboardType:
            isPassword ? TextInputType.text : TextInputType.emailAddress,
        style: const TextStyle(
          color: AppColors.darkPlum,
          fontSize: 15,
        ),
        decoration: InputDecoration(
          hintText: hint,
          hintStyle: TextStyle(
            color: AppColors.deepMauve.withOpacity(0.65),
            fontSize: 15,
          ),
          prefixIcon: Icon(
            icon,
            color: AppColors.deepMauve,
            size: 22,
          ),
          suffixIcon: isPassword
              ? IconButton(
                  onPressed: () {
                    setState(() {
                      isPasswordVisible = !isPasswordVisible;
                    });
                  },
                  icon: Icon(
                    isPasswordVisible
                        ? Icons.visibility_off_outlined
                        : Icons.visibility_outlined,
                    color: AppColors.deepMauve,
                  ),
                )
              : null,
          border: InputBorder.none,
          contentPadding: const EdgeInsets.symmetric(
            vertical: 20,
          ),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.mauveMist,
      body: Stack(
        children: [
          // Soft luxury background
          Positioned.fill(
            child: Container(
              decoration: const BoxDecoration(
                gradient: LinearGradient(
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                  colors: [
                    Color(0xFFF9F0F5),
                    Color(0xFFF3E5EC),
                    Color(0xFFEAD8E3),
                  ],
                ),
              ),
            ),
          ),

          // Decorative flowers
          Positioned(
            top: -25,
            right: -30,
            child: Icon(
              Icons.local_florist_rounded,
              size: 175,
              color: AppColors.dustyMauve.withOpacity(0.22),
            ),
          ),

          Positioned(
            bottom: -35,
            left: -35,
            child: Icon(
              Icons.local_florist_rounded,
              size: 150,
              color: AppColors.dustyMauve.withOpacity(0.18),
            ),
          ),

          SafeArea(
            child: Center(
              child: SingleChildScrollView(
                padding: const EdgeInsets.symmetric(
                  horizontal: 28,
                  vertical: 24,
                ),
                child: ConstrainedBox(
                  constraints: const BoxConstraints(
                    maxWidth: 430,
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.center,
                    children: [
                      const SizedBox(height: 12),

                      // Brand logo
                      Icon(
                        Icons.checkroom_rounded,
                        size: 48,
                        color: AppColors.darkPlum,
                      ),

                      const SizedBox(height: 5),

                      const Text(
                        'LÜBSA',
                        style: TextStyle(
                          fontSize: 39,
                          fontWeight: FontWeight.w400,
                          letterSpacing: 7,
                          color: AppColors.darkPlum,
                        ),
                      ),

                      const SizedBox(height: 5),

                      const Text(
                        'Your Style. Our Way.',
                        style: TextStyle(
                          fontSize: 13,
                          letterSpacing: 2,
                          color: AppColors.deepMauve,
                        ),
                      ),

                      const SizedBox(height: 18),

                      Row(
                        children: [
                          Expanded(
                            child: Divider(
                              color: AppColors.dustyMauve.withOpacity(0.6),
                            ),
                          ),
                          const Padding(
                            padding: EdgeInsets.symmetric(horizontal: 12),
                            child: Icon(
                              Icons.auto_awesome,
                              color: AppColors.deepMauve,
                              size: 19,
                            ),
                          ),
                          Expanded(
                            child: Divider(
                              color: AppColors.dustyMauve.withOpacity(0.6),
                            ),
                          ),
                        ],
                      ),

                      const SizedBox(height: 25),

                      // Welcome title
                      const Text(
                        'Welcome Back ✨',
                        textAlign: TextAlign.center,
                        style: TextStyle(
                          fontSize: 34,
                          fontWeight: FontWeight.w700,
                          color: AppColors.darkPlum,
                          letterSpacing: -0.8,
                        ),
                      ),

                      const SizedBox(height: 10),

                      const Text(
                        'Sign in to continue your style journey.',
                        textAlign: TextAlign.center,
                        style: TextStyle(
                          fontSize: 15,
                          color: AppColors.deepMauve,
                        ),
                      ),

                      const SizedBox(height: 35),

                      // Email
                      _buildInput(
                        controller: emailController,
                        hint: 'Enter your email',
                        icon: Icons.mail_outline_rounded,
                      ),

                      const SizedBox(height: 18),

                      // Password
                      _buildInput(
                        controller: passwordController,
                        hint: 'Enter your password',
                        icon: Icons.lock_outline_rounded,
                        isPassword: true,
                      ),

                      const SizedBox(height: 5),

                      Align(
                        alignment: Alignment.centerRight,
                        child: TextButton(
                          onPressed: () {
                            _showMessage(
                              'Password recovery is not available yet.',
                            );
                          },
                          child: const Text(
                            'Forgot Password?',
                            style: TextStyle(
                              color: AppColors.deepMauve,
                              fontSize: 14,
                              fontWeight: FontWeight.w500,
                            ),
                          ),
                        ),
                      ),

                      const SizedBox(height: 12),

                      // Login button
                      SizedBox(
                        width: double.infinity,
                        height: 59,
                        child: ElevatedButton(
                          onPressed: _login,
                          style: ElevatedButton.styleFrom(
                            backgroundColor: AppColors.deepMauve,
                            foregroundColor: Colors.white,
                            elevation: 5,
                            shadowColor: AppColors.deepMauve.withOpacity(0.3),
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(30),
                            ),
                          ),
                          child: const Text(
                            'SIGN IN',
                            style: TextStyle(
                              fontSize: 16,
                              fontWeight: FontWeight.bold,
                              letterSpacing: 4,
                            ),
                          ),
                        ),
                      ),

                      const SizedBox(height: 28),

                      Row(
                        children: [
                          Expanded(
                            child: Divider(
                              color: AppColors.dustyMauve.withOpacity(0.6),
                            ),
                          ),
                          const Padding(
                            padding: EdgeInsets.symmetric(horizontal: 10),
                            child: Icon(
                              Icons.auto_awesome,
                              color: AppColors.deepMauve,
                              size: 17,
                            ),
                          ),
                          Expanded(
                            child: Divider(
                              color: AppColors.dustyMauve.withOpacity(0.6),
                            ),
                          ),
                        ],
                      ),

                      const SizedBox(height: 15),

                      // Create account
                      Wrap(
                        alignment: WrapAlignment.center,
                        crossAxisAlignment: WrapCrossAlignment.center,
                        children: [
                          const Text(
                            "Don't have an account? ",
                            style: TextStyle(
                              color: AppColors.deepMauve,
                              fontSize: 13,
                            ),
                          ),
                          TextButton(
                            onPressed: () {
                              Navigator.push(
                                context,
                                MaterialPageRoute(
                                  builder: (context) => const SignupScreen(),
                                ),
                              );
                            },
                            style: TextButton.styleFrom(
                              padding: const EdgeInsets.symmetric(
                                horizontal: 5,
                              ),
                            ),
                            child: const Text(
                              'Create Account',
                              style: TextStyle(
                                color: AppColors.darkPlum,
                                fontSize: 14,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                          ),
                        ],
                      ),

                      const SizedBox(height: 10),
                    ],
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
