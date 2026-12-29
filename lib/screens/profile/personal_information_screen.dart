import 'package:flutter/material.dart';
import '../../theme/app_colors.dart';
import '../../data/account_data.dart';

class PersonalInformationScreen extends StatefulWidget {
  const PersonalInformationScreen({super.key});

  @override
  State<PersonalInformationScreen> createState() =>
      _PersonalInformationScreenState();
}

class _PersonalInformationScreenState extends State<PersonalInformationScreen> {
  final _formKey = GlobalKey<FormState>();

  late final TextEditingController _nameController;
  late final TextEditingController _usernameController;
  late final TextEditingController _bioController;

  @override
  void initState() {
    super.initState();

    _nameController = TextEditingController(text: AccountData.fullName);
    _usernameController = TextEditingController(text: AccountData.username);
    _bioController = TextEditingController(text: AccountData.bio);
  }

  @override
  void dispose() {
    _nameController.dispose();
    _usernameController.dispose();
    _bioController.dispose();
    super.dispose();
  }

  void _saveInformation() {
    if (_formKey.currentState!.validate()) {
      AccountData.fullName = _nameController.text.trim();
      AccountData.username = _usernameController.text.trim();
      AccountData.bio = _bioController.text.trim();

      Navigator.pop(context, true);
    }
  }

  Widget _buildField({
    required String label,
    required String hint,
    required IconData icon,
    required TextEditingController controller,
    required bool isDark,
    int maxLines = 1,
  }) {
    final textColor = isDark ? AppColors.white : AppColors.darkPlum;

    final secondaryColor =
        isDark ? const Color(0xFFC5A3B9) : AppColors.deepMauve;

    final fieldColor = isDark ? const Color(0xFF3D3340) : AppColors.white;

    final borderColor = isDark ? const Color(0xFF57485B) : AppColors.warmNude;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          label,
          style: TextStyle(
            color: textColor,
            fontSize: 13,
            fontWeight: FontWeight.bold,
          ),
        ),
        const SizedBox(height: 9),
        TextFormField(
          controller: controller,
          maxLines: maxLines,
          style: TextStyle(
            color: textColor,
            fontSize: 14,
          ),
          validator: (value) {
            if (value == null || value.trim().isEmpty) {
              return 'This field cannot be empty';
            }
            return null;
          },
          decoration: InputDecoration(
            hintText: hint,
            hintStyle: TextStyle(
              color: secondaryColor.withOpacity(0.7),
              fontSize: 13,
            ),
            prefixIcon: Icon(
              icon,
              color: secondaryColor,
            ),
            filled: true,
            fillColor: fieldColor,
            border: OutlineInputBorder(
              borderRadius: BorderRadius.circular(16),
              borderSide: BorderSide.none,
            ),
            enabledBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(16),
              borderSide: BorderSide(
                color: borderColor,
              ),
            ),
            focusedBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(16),
              borderSide: BorderSide(
                color: secondaryColor,
                width: 1.5,
              ),
            ),
            errorBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(16),
              borderSide: const BorderSide(
                color: Colors.redAccent,
              ),
            ),
            focusedErrorBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(16),
              borderSide: const BorderSide(
                color: Colors.redAccent,
                width: 1.5,
              ),
            ),
          ),
        ),
      ],
    );
  }

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;

    final backgroundColor =
        isDark ? const Color(0xFF241F28) : AppColors.mauveMist;

    final textColor = isDark ? AppColors.white : AppColors.darkPlum;

    final secondaryColor =
        isDark ? const Color(0xFFC5A3B9) : AppColors.deepMauve;

    final avatarColor = isDark ? const Color(0xFF493B4D) : AppColors.warmNude;

    return Scaffold(
      backgroundColor: backgroundColor,
      appBar: AppBar(
        backgroundColor: backgroundColor,
        elevation: 0,
        centerTitle: true,
        iconTheme: IconThemeData(
          color: textColor,
        ),
        title: Text(
          'PERSONAL INFORMATION',
          style: TextStyle(
            color: textColor,
            fontSize: 15,
            fontWeight: FontWeight.bold,
            letterSpacing: 1,
          ),
        ),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(22),
        child: Form(
          key: _formKey,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Center(
                child: Container(
                  width: 95,
                  height: 95,
                  decoration: BoxDecoration(
                    color: avatarColor,
                    shape: BoxShape.circle,
                    border: Border.all(
                      color: AppColors.champagneGold,
                      width: 3,
                    ),
                  ),
                  child: Icon(
                    Icons.person_rounded,
                    color: secondaryColor,
                    size: 55,
                  ),
                ),
              ),
              const SizedBox(height: 18),
              Center(
                child: Text(
                  'Edit Your Profile',
                  style: TextStyle(
                    color: textColor,
                    fontSize: 21,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
              const SizedBox(height: 8),
              Center(
                child: Text(
                  'Keep your personal details up to date.',
                  style: TextStyle(
                    color: secondaryColor,
                    fontSize: 12,
                  ),
                ),
              ),
              const SizedBox(height: 32),
              _buildField(
                label: 'Full Name',
                hint: 'Enter your full name',
                icon: Icons.person_outline_rounded,
                controller: _nameController,
                isDark: isDark,
              ),
              const SizedBox(height: 22),
              _buildField(
                label: 'Username',
                hint: 'Enter your username',
                icon: Icons.alternate_email_rounded,
                controller: _usernameController,
                isDark: isDark,
              ),
              const SizedBox(height: 22),
              _buildField(
                label: 'Bio',
                hint: 'Tell us about yourself',
                icon: Icons.favorite_border_rounded,
                controller: _bioController,
                maxLines: 3,
                isDark: isDark,
              ),
              const SizedBox(height: 35),
              SizedBox(
                width: double.infinity,
                height: 54,
                child: ElevatedButton(
                  onPressed: _saveInformation,
                  style: ElevatedButton.styleFrom(
                    backgroundColor:
                        isDark ? const Color(0xFF493B4D) : AppColors.deepMauve,
                    foregroundColor:
                        isDark ? AppColors.champagneGold : AppColors.white,
                    elevation: 0,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(17),
                    ),
                  ),
                  child: const Text(
                    'SAVE CHANGES',
                    style: TextStyle(
                      fontSize: 13,
                      fontWeight: FontWeight.bold,
                      letterSpacing: 1.5,
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
