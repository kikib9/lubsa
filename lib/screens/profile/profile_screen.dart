import 'package:flutter/material.dart';
import '../../theme/app_colors.dart';
import '../../theme/app_theme.dart';
import '../../data/account_data.dart';
import 'personal_information_screen.dart';
import 'email_address_screen.dart';

class ProfileScreen extends StatefulWidget {
  const ProfileScreen({super.key});

  @override
  State<ProfileScreen> createState() => _ProfileScreenState();
}

class _ProfileScreenState extends State<ProfileScreen> {
  bool notificationsEnabled = true;

  bool darkModeEnabled = AppTheme.themeMode.value == ThemeMode.dark;

  bool get isDark => Theme.of(context).brightness == Brightness.dark;

  Color get backgroundColor => Theme.of(context).scaffoldBackgroundColor;

  Color get surfaceColor => Theme.of(context).colorScheme.surface;

  Color get textColor => Theme.of(context).colorScheme.onSurface;

  Color get primaryColor => Theme.of(context).colorScheme.primary;

  Color get secondaryColor =>
      isDark ? AppColors.champagneGold : AppColors.deepMauve;

  void _showMessage(String message) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(message),
        backgroundColor: isDark ? const Color(0xFF6B536F) : AppColors.deepMauve,
        behavior: SnackBarBehavior.floating,
      ),
    );
  }

  Future<void> _openPersonalInformation() async {
    final updated = await Navigator.push<bool>(
      context,
      MaterialPageRoute(
        builder: (context) => const PersonalInformationScreen(),
      ),
    );

    if (!mounted) return;

    if (updated == true) {
      setState(() {});
      _showMessage(
        'Personal information updated successfully!',
      );
    }
  }

  Future<void> _openEmailAddress() async {
    final updated = await Navigator.push<bool>(
      context,
      MaterialPageRoute(
        builder: (context) => const EmailAddressScreen(),
      ),
    );

    if (!mounted) return;

    if (updated == true) {
      setState(() {});
      _showMessage(
        'Email address updated successfully!',
      );
    }
  }

  void _showAbout() {
    showDialog(
      context: context,
      builder: (context) {
        final dark = Theme.of(context).brightness == Brightness.dark;

        return AlertDialog(
          backgroundColor: dark ? const Color(0xFF493B4D) : AppColors.mauveMist,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(22),
          ),
          title: Text(
            'About LÜBSA',
            style: TextStyle(
              color: dark ? AppColors.white : AppColors.darkPlum,
              fontWeight: FontWeight.bold,
            ),
          ),
          content: Text(
            'LÜBSA is your personal smart wardrobe assistant. '
            'Organize your clothes, create beautiful outfits, '
            'and discover your personal style.\n\n'
            'Your Style, Organized.',
            style: TextStyle(
              color: dark ? AppColors.dustyMauve : AppColors.deepMauve,
              height: 1.6,
            ),
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(context),
              child: Text(
                'CLOSE',
                style: TextStyle(
                  color: dark ? AppColors.champagneGold : AppColors.deepMauve,
                ),
              ),
            ),
          ],
        );
      },
    );
  }

  Widget _sectionTitle(String title) {
    return Padding(
      padding: const EdgeInsets.only(
        top: 25,
        bottom: 12,
      ),
      child: Text(
        title,
        style: TextStyle(
          color: textColor,
          fontSize: 17,
          fontWeight: FontWeight.bold,
        ),
      ),
    );
  }

  Widget _settingsTile({
    required IconData icon,
    required String title,
    String? subtitle,
    Widget? trailing,
    VoidCallback? onTap,
  }) {
    return Container(
      margin: const EdgeInsets.only(bottom: 10),
      decoration: BoxDecoration(
        color: surfaceColor,
        borderRadius: BorderRadius.circular(17),
      ),
      child: ListTile(
        contentPadding: const EdgeInsets.symmetric(
          horizontal: 16,
          vertical: 5,
        ),
        leading: Container(
          width: 42,
          height: 42,
          decoration: BoxDecoration(
            color: isDark ? const Color(0xFF493B4D) : AppColors.warmNude,
            borderRadius: BorderRadius.circular(13),
          ),
          child: Icon(
            icon,
            color: primaryColor,
            size: 22,
          ),
        ),
        title: Text(
          title,
          style: TextStyle(
            color: textColor,
            fontWeight: FontWeight.w600,
            fontSize: 14,
          ),
        ),
        subtitle: subtitle == null
            ? null
            : Text(
                subtitle,
                style: TextStyle(
                  color: secondaryColor,
                  fontSize: 11,
                ),
              ),
        trailing: trailing ??
            Icon(
              Icons.arrow_forward_ios_rounded,
              size: 15,
              color: primaryColor,
            ),
        onTap: onTap,
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: backgroundColor,
      appBar: AppBar(
        backgroundColor: backgroundColor,
        elevation: 0,
        centerTitle: true,
        title: Text(
          'MY PROFILE',
          style: TextStyle(
            color: textColor,
            fontWeight: FontWeight.bold,
            letterSpacing: 1.5,
            fontSize: 16,
          ),
        ),
        iconTheme: IconThemeData(
          color: textColor,
        ),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.fromLTRB(
          22,
          15,
          22,
          30,
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Container(
              width: double.infinity,
              padding: const EdgeInsets.symmetric(
                vertical: 28,
                horizontal: 20,
              ),
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  colors: isDark
                      ? const [
                          Color(0xFF5C465D),
                          Color(0xFF403544),
                        ]
                      : const [
                          AppColors.deepMauve,
                          AppColors.dustyMauve,
                        ],
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                ),
                borderRadius: BorderRadius.circular(25),
              ),
              child: Column(
                children: [
                  Container(
                    width: 90,
                    height: 90,
                    decoration: BoxDecoration(
                      color:
                          isDark ? const Color(0xFF302832) : AppColors.warmNude,
                      shape: BoxShape.circle,
                      border: Border.all(
                        color: AppColors.champagneGold,
                        width: 3,
                      ),
                    ),
                    child: Icon(
                      Icons.person_rounded,
                      size: 52,
                      color:
                          isDark ? AppColors.dustyMauve : AppColors.deepMauve,
                    ),
                  ),
                  const SizedBox(height: 15),
                  Text(
                    AccountData.fullName,
                    textAlign: TextAlign.center,
                    style: const TextStyle(
                      color: AppColors.white,
                      fontSize: 21,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const SizedBox(height: 6),
                  Text(
                    AccountData.bio,
                    textAlign: TextAlign.center,
                    style: const TextStyle(
                      color: AppColors.white,
                      fontSize: 13,
                    ),
                  ),
                  const SizedBox(height: 18),
                  Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 17,
                      vertical: 8,
                    ),
                    decoration: BoxDecoration(
                      color: AppColors.white.withOpacity(0.2),
                      borderRadius: BorderRadius.circular(20),
                    ),
                    child: const Text(
                      'LÜBSA MEMBER',
                      style: TextStyle(
                        color: AppColors.white,
                        fontSize: 10,
                        letterSpacing: 1.5,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                ],
              ),
            ),
            _sectionTitle('Account'),
            _settingsTile(
              icon: Icons.person_outline_rounded,
              title: 'Personal Information',
              subtitle: 'Manage your profile details',
              onTap: _openPersonalInformation,
            ),
            _settingsTile(
              icon: Icons.email_outlined,
              title: 'Email Address',
              subtitle: AccountData.email,
              onTap: _openEmailAddress,
            ),
            _sectionTitle('Preferences'),
            _settingsTile(
              icon: Icons.notifications_none_rounded,
              title: 'Notifications',
              subtitle: 'Receive style updates',
              trailing: Switch(
                value: notificationsEnabled,
                activeColor: AppColors.champagneGold,
                activeTrackColor: primaryColor,
                onChanged: (value) {
                  setState(() {
                    notificationsEnabled = value;
                  });
                },
              ),
            ),
            _settingsTile(
              icon: Icons.dark_mode_outlined,
              title: 'Dark Mode',
              subtitle: 'Change the appearance',
              trailing: Switch(
                value: darkModeEnabled,
                activeColor: AppColors.champagneGold,
                activeTrackColor: primaryColor,
                onChanged: (value) {
                  setState(() {
                    darkModeEnabled = value;
                  });

                  AppTheme.themeMode.value =
                      value ? ThemeMode.dark : ThemeMode.light;

                  _showMessage(
                    value ? 'Dark mode enabled' : 'Light mode enabled',
                  );
                },
              ),
            ),
            _sectionTitle('More'),
            _settingsTile(
              icon: Icons.info_outline_rounded,
              title: 'About LÜBSA',
              subtitle: 'Learn more about the app',
              onTap: _showAbout,
            ),
            _settingsTile(
              icon: Icons.help_outline_rounded,
              title: 'Help & Support',
              subtitle: 'Get assistance',
              onTap: () {
                _showMessage('Help & Support');
              },
            ),
            const SizedBox(height: 25),
            Center(
              child: Column(
                children: [
                  Text(
                    'LÜBSA',
                    style: TextStyle(
                      color: primaryColor,
                      fontSize: 23,
                      fontWeight: FontWeight.bold,
                      letterSpacing: 4,
                    ),
                  ),
                  const SizedBox(height: 6),
                  Text(
                    'YOUR STYLE, ORGANIZED.',
                    style: TextStyle(
                      color: primaryColor,
                      fontSize: 9,
                      letterSpacing: 1.5,
                    ),
                  ),
                  const SizedBox(height: 10),
                  Text(
                    'Version 1.0.0',
                    style: TextStyle(
                      color: primaryColor.withOpacity(0.7),
                      fontSize: 11,
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
