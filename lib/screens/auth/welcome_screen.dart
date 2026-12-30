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
        child: Stack(
          children: [
            Positioned(
              top: -75,
              right: -65,
              child: _circle(210, AppColors.warmNude.withOpacity(0.45)),
            ),
            Positioned(
              bottom: 90,
              left: -100,
              child: _circle(210, AppColors.dustyMauve.withOpacity(0.15)),
            ),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 26),
              child: Column(
                children: [
                  const SizedBox(height: 24),

                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      const Icon(
                        Icons.checkroom_rounded,
                        color: AppColors.deepMauve,
                        size: 27,
                      ),
                      const SizedBox(width: 9),
                      const Text(
                        'LÜBSA',
                        style: TextStyle(
                          fontSize: 25,
                          fontWeight: FontWeight.bold,
                          letterSpacing: 5,
                          color: AppColors.darkPlum,
                        ),
                      ),
                    ],
                  ),

                  const Spacer(),

                  const Text(
                    'YOUR STYLE,',
                    style: TextStyle(
                      fontSize: 15,
                      letterSpacing: 4,
                      fontWeight: FontWeight.w500,
                      color: AppColors.deepMauve,
                    ),
                  ),

                  const SizedBox(height: 5),

                  const Text(
                    'Your Story.',
                    style: TextStyle(
                      fontSize: 39,
                      fontWeight: FontWeight.w600,
                      color: AppColors.darkPlum,
                      letterSpacing: 0.5,
                    ),
                  ),

                  const SizedBox(height: 25),

                  // Fashion editorial composition
                  SizedBox(
                    height: 310,
                    child: Stack(
                      alignment: Alignment.center,
                      children: [
                        Container(
                          width: 245,
                          height: 285,
                          decoration: BoxDecoration(
                            color: AppColors.warmNude,
                            borderRadius: BorderRadius.circular(125),
                            border: Border.all(
                              color: AppColors.champagneGold.withOpacity(0.7),
                              width: 1.5,
                            ),
                          ),
                        ),
                        Positioned(
                          top: 20,
                          child: Container(
                            width: 205,
                            height: 260,
                            decoration: BoxDecoration(
                              color: const Color(0xFFE8DCE5),
                              borderRadius: BorderRadius.circular(110),
                            ),
                            child: const Icon(
                              Icons.checkroom_rounded,
                              size: 125,
                              color: AppColors.deepMauve,
                            ),
                          ),
                        ),
                        Positioned(
                          left: 0,
                          top: 55,
                          child: _fashionCard(
                            Icons.shopping_bag_outlined,
                            'YOUR',
                            'WARDROBE',
                          ),
                        ),
                        Positioned(
                          right: 0,
                          bottom: 45,
                          child: _fashionCard(
                            Icons.auto_awesome_outlined,
                            'YOUR',
                            'STYLE',
                          ),
                        ),
                        Positioned(
                          right: 42,
                          top: 5,
                          child: Icon(
                            Icons.auto_awesome,
                            color: AppColors.champagneGold,
                            size: 30,
                          ),
                        ),
                        Positioned(
                          left: 45,
                          bottom: 5,
                          child: Icon(
                            Icons.star_rounded,
                            color: AppColors.champagneGold,
                            size: 28,
                          ),
                        ),
                      ],
                    ),
                  ),

                  const SizedBox(height: 17),

                  const Text(
                    'Dress Beautifully. Feel Confident.',
                    textAlign: TextAlign.center,
                    style: TextStyle(
                      fontSize: 19,
                      fontWeight: FontWeight.w600,
                      color: AppColors.darkPlum,
                    ),
                  ),

                  const SizedBox(height: 10),

                  const Text(
                    'Organize your wardrobe, discover new looks\n'
                    'and make every outfit special.',
                    textAlign: TextAlign.center,
                    style: TextStyle(
                      fontSize: 13,
                      height: 1.7,
                      color: AppColors.deepMauve,
                    ),
                  ),

                  const Spacer(),

                  SizedBox(
                    width: double.infinity,
                    height: 58,
                    child: ElevatedButton(
                      style: ElevatedButton.styleFrom(
                        backgroundColor: AppColors.deepMauve,
                        foregroundColor: Colors.white,
                        elevation: 5,
                        shadowColor: AppColors.deepMauve.withOpacity(0.3),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(18),
                        ),
                      ),
                      onPressed: () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (context) => const LoginScreen(),
                          ),
                        );
                      },
                      child: const Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Text(
                            'GET STARTED',
                            style: TextStyle(
                              fontSize: 14,
                              fontWeight: FontWeight.bold,
                              letterSpacing: 2,
                            ),
                          ),
                          SizedBox(width: 12),
                          Icon(Icons.arrow_forward_rounded, size: 20),
                        ],
                      ),
                    ),
                  ),

                  const SizedBox(height: 22),

                  const Text(
                    'YOUR STYLE. YOUR WAY.',
                    style: TextStyle(
                      fontSize: 10,
                      letterSpacing: 2.5,
                      color: AppColors.deepMauve,
                    ),
                  ),

                  const SizedBox(height: 12),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  static Widget _circle(double size, Color color) {
    return Container(
      width: size,
      height: size,
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        color: color,
      ),
    );
  }

  static Widget _fashionCard(
    IconData icon,
    String firstLine,
    String secondLine,
  ) {
    return Container(
      padding: const EdgeInsets.symmetric(
        horizontal: 12,
        vertical: 13,
      ),
      decoration: BoxDecoration(
        color: Colors.white.withOpacity(0.95),
        borderRadius: BorderRadius.circular(16),
        boxShadow: [
          BoxShadow(
            color: AppColors.darkPlum.withOpacity(0.09),
            blurRadius: 15,
            offset: const Offset(0, 5),
          ),
        ],
      ),
      child: Column(
        children: [
          Icon(
            icon,
            size: 25,
            color: AppColors.deepMauve,
          ),
          const SizedBox(height: 5),
          Text(
            firstLine,
            style: const TextStyle(
              fontSize: 8,
              letterSpacing: 1,
              color: AppColors.deepMauve,
            ),
          ),
          Text(
            secondLine,
            style: const TextStyle(
              fontSize: 9,
              fontWeight: FontWeight.bold,
              letterSpacing: 0.7,
              color: AppColors.darkPlum,
            ),
          ),
        ],
      ),
    );
  }
}
