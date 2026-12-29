import 'package:flutter/material.dart';
import '../../theme/app_colors.dart';
import 'login_screen.dart';

class WelcomeScreen extends StatelessWidget {
  const WelcomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.mauveMist,
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 28),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              const Spacer(),
              Container(
                width: 110,
                height: 110,
                decoration: BoxDecoration(
                  color: AppColors.warmNude,
                  borderRadius: BorderRadius.circular(35),
                ),
                child: const Icon(
                  Icons.checkroom_rounded,
                  size: 58,
                  color: AppColors.deepMauve,
                ),
              ),
              const SizedBox(height: 30),
              const Text(
                'LÜBSA',
                style: TextStyle(
                  fontSize: 42,
                  fontWeight: FontWeight.bold,
                  letterSpacing: 7,
                  color: AppColors.darkPlum,
                ),
              ),
              const SizedBox(height: 12),
              const Text(
                'Your Style, Organized.',
                style: TextStyle(
                  fontSize: 16,
                  letterSpacing: 1.2,
                  color: AppColors.deepMauve,
                ),
              ),
              const SizedBox(height: 25),
              Container(
                width: 55,
                height: 2,
                color: AppColors.champagneGold,
              ),
              const Spacer(),
              SizedBox(
                width: double.infinity,
                height: 56,
                child: ElevatedButton(
                  onPressed: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (context) => const LoginScreen(),
                      ),
                    );
                  },
                  child: const Text(
                    'GET STARTED',
                    style: TextStyle(
                      fontSize: 14,
                      fontWeight: FontWeight.bold,
                      letterSpacing: 2,
                    ),
                  ),
                ),
              ),
              const SizedBox(height: 25),
            ],
          ),
        ),
      ),
    );
  }
}
