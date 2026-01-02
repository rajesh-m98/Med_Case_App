import 'package:intl/intl.dart';

class AppUtils {
  // Date Formatting
  static String formatDate(DateTime date) {
    return DateFormat('dd MMM yyyy').format(date); // e.g., 12 Jan 2025
  }

  static String formatTime(DateTime date) {
    return DateFormat('hh:mm a').format(date); // e.g., 10:30 AM
  }

  static String formatDateTime(DateTime date) {
    return DateFormat('dd MMM yyyy, hh:mm a').format(date);
  }

  // String Extensions
  static String capitalize(String s) {
    if (s.isEmpty) return s;
    return s[0].toUpperCase() + s.substring(1);
  }

  // Validation
  static bool isValidEmail(String email) {
    return RegExp(r"^[a-zA-Z0-9.]+@[a-zA-Z0-9]+\.[a-zA-Z]+").hasMatch(email);
  }

  static bool isValidPhone(String phone) {
    return RegExp(r"^\+?[0-9]{10,13}$").hasMatch(phone);
  }
}
