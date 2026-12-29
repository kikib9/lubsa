class AuthData {
  static String fullName = '';
  static String email = '';
  static String password = '';

  static bool register({
    required String name,
    required String userEmail,
    required String userPassword,
  }) {
    if (email.isNotEmpty && email.toLowerCase() == userEmail.toLowerCase()) {
      return false;
    }

    fullName = name.trim();
    email = userEmail.trim().toLowerCase();
    password = userPassword;

    return true;
  }

  static bool login({
    required String userEmail,
    required String userPassword,
  }) {
    return email.isNotEmpty &&
        email == userEmail.trim().toLowerCase() &&
        password == userPassword;
  }
}
