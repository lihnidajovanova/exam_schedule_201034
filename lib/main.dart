import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import 'screens/exam_list_screen.dart';

void main() {
  WidgetsFlutterBinding.ensureInitialized();
  runApp(const ExamScheduleApp());
}

class ExamScheduleApp extends StatefulWidget {
  const ExamScheduleApp({super.key});

  static _ExamScheduleAppState? of(BuildContext context) {
    return context.findAncestorStateOfType<_ExamScheduleAppState>();
  }

  @override
  State<ExamScheduleApp> createState() => _ExamScheduleAppState();
}

class _ExamScheduleAppState extends State<ExamScheduleApp> {
  ThemeMode _themeMode = ThemeMode.system;

  ThemeMode get themeMode => _themeMode;

  void cycleThemeMode() {
    setState(() {
      if (_themeMode == ThemeMode.system) {
        _themeMode = ThemeMode.dark;
      } else if (_themeMode == ThemeMode.dark) {
        _themeMode = ThemeMode.light;
      } else {
        _themeMode = ThemeMode.system;
      }
    });
  }

  ThemeData _buildTheme(Brightness brightness) {
    final bool isDark = brightness == Brightness.dark;

    final colorScheme = ColorScheme.fromSeed(
      seedColor: const Color(0xFF3949AB),
      secondary: const Color(0xFF00897B),
      brightness: brightness,
    );

    final Color topBottomDark = const Color(0xFF0B0E14);
    final Color appBarBg = isDark ? topBottomDark : colorScheme.primary;
    final Color appBarFg = isDark
        ? const Color(0xFFF3F4F6)
        : colorScheme.onPrimary;

    return ThemeData(
      useMaterial3: true,
      colorScheme: colorScheme,
      scaffoldBackgroundColor: isDark
          ? const Color(0xFF0F131A)
          : const Color(0xFFF6F7FB),
      appBarTheme: AppBarTheme(
        centerTitle: false,
        elevation: 0,
        scrolledUnderElevation: 0,
        surfaceTintColor: Colors.transparent,
        backgroundColor: appBarBg,
        foregroundColor: appBarFg,
        systemOverlayStyle: SystemUiOverlayStyle(
          statusBarColor: isDark ? topBottomDark : Colors.transparent,
          statusBarIconBrightness: isDark ? Brightness.light : Brightness.light,
          statusBarBrightness: isDark ? Brightness.dark : Brightness.dark,
          systemNavigationBarColor: isDark ? topBottomDark : Colors.white,
          systemNavigationBarIconBrightness: isDark
              ? Brightness.light
              : Brightness.dark,
        ),
        titleTextStyle: const TextStyle(
          fontSize: 19,
          fontWeight: FontWeight.w600,
        ),
      ),
      cardTheme: CardThemeData(
        elevation: 0,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
      ),
      dividerTheme: DividerThemeData(
        color: isDark ? const Color(0xFF283040) : const Color(0xFFE5E7EB),
        thickness: 1,
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Распоред за испити - 201034',
      debugShowCheckedModeBanner: false,
      themeMode: _themeMode,
      theme: _buildTheme(Brightness.light),
      darkTheme: _buildTheme(Brightness.dark),
      home: const HomeScreen(),
    );
  }
}
