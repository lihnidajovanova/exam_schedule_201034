import 'package:flutter/material.dart';

class ExamAppearance {
  static String formatDate(DateTime dateTime) {
    final day = dateTime.day.toString().padLeft(2, '0');
    final month = dateTime.month.toString().padLeft(2, '0');
    return '$day.$month.${dateTime.year}';
  }

  static String formatTime(DateTime dateTime) {
    final hour = dateTime.hour.toString().padLeft(2, '0');
    final minute = dateTime.minute.toString().padLeft(2, '0');
    return '$hour:$minute';
  }

  static IconData iconForSubject(String subjectName) {
    final normalized = subjectName.toLowerCase();

    if (normalized.contains('мобилн')) {
      return Icons.smartphone_rounded;
    }
    if (normalized.contains('оперативн')) {
      return Icons.terminal_rounded;
    }
    if (normalized.contains('слика')) {
      return Icons.image_rounded;
    }
    if (normalized.contains('тестирање') || normalized.contains('квалитет')) {
      return Icons.bug_report_rounded;
    }
    if (normalized.contains('интелигенција')) {
      return Icons.psychology_rounded;
    }
    if (normalized.contains('бази')) {
      return Icons.storage_rounded;
    }
    if (normalized.contains('веб')) {
      return Icons.language_rounded;
    }
    if (normalized.contains('мрежи') || normalized.contains('безбедност')) {
      return Icons.security_rounded;
    }
    if (normalized.contains('мултимедијалн')) {
      return Icons.perm_media_rounded;
    }
    if (normalized.contains('математика')) {
      return Icons.calculate_rounded;
    }
    if (normalized.contains('податоци') || normalized.contains('наука')) {
      return Icons.insights_rounded;
    }

    return Icons.menu_book_rounded;
  }
}
