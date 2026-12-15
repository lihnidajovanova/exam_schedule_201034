import 'package:flutter/material.dart';

import '../main.dart';
import '../models/exam.dart';
import '../utils/exam_data.dart';
import '../widgets/exam_card.dart';
import 'exam_detail_screen.dart';

class HomeScreen extends StatelessWidget {
  static const String studentIndex = '201034';

  const HomeScreen({super.key});

  IconData _themeIcon(ThemeMode mode) {
    switch (mode) {
      case ThemeMode.dark:
        return Icons.dark_mode_rounded;
      case ThemeMode.light:
        return Icons.light_mode_rounded;
      case ThemeMode.system:
        return Icons.brightness_auto_rounded;
    }
  }

  String _themeTooltip(ThemeMode mode) {
    switch (mode) {
      case ThemeMode.dark:
        return 'Тема: Темна';
      case ThemeMode.light:
        return 'Тема: Светла';
      case ThemeMode.system:
        return 'Тема: Автоматска';
    }
  }

  @override
  Widget build(BuildContext context) {
    final bool isDark = Theme.of(context).brightness == Brightness.dark;
    final appState = ExamScheduleApp.of(context);
    final currentMode = appState?.themeMode ?? ThemeMode.system;

    final List<Exam> exams = ExamData.getExams()
      ..sort((a, b) => a.dateTime.compareTo(b.dateTime));

    final int upcomingCount = exams.where((e) => !e.isPast).length;
    final int pastCount = exams.where((e) => e.isPast).length;

    final Color topBottomBarColor = isDark
        ? const Color(0xFF0B0E14)
        : Colors.white;
    final Color surfaceCard = isDark ? const Color(0xFF171D28) : Colors.white;
    final Color surfaceBorder = isDark
        ? const Color(0xFF283040)
        : const Color(0xFFE0E4EE);

    return Scaffold(
      appBar: AppBar(
        title: const Text('Распоред за испити · $studentIndex'),
        actions: [
          IconButton(
            tooltip: _themeTooltip(currentMode),
            onPressed: appState?.cycleThemeMode,
            icon: Icon(_themeIcon(currentMode)),
          ),
        ],
      ),
      body: Column(
        children: [
          Container(
            width: double.infinity,
            margin: const EdgeInsets.fromLTRB(14, 14, 14, 6),
            padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
            decoration: BoxDecoration(
              color: surfaceCard,
              borderRadius: BorderRadius.circular(16),
              border: Border.all(color: surfaceBorder),
            ),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceAround,
              children: [
                _statItem(
                  label: 'Следни',
                  count: upcomingCount,
                  color: isDark
                      ? const Color(0xFF64FFDA)
                      : const Color(0xFF00796B),
                  bgColor: isDark
                      ? const Color(0xFF133834)
                      : const Color(0xFFE0F2F1),
                  labelColor: isDark
                      ? const Color(0xFFD1D5DB)
                      : const Color(0xFF374151),
                ),
                Container(height: 30, width: 1, color: surfaceBorder),
                _statItem(
                  label: 'Положени',
                  count: pastCount,
                  color: isDark
                      ? const Color(0xFF9CA3AF)
                      : const Color(0xFF4B5563),
                  bgColor: isDark
                      ? const Color(0xFF222936)
                      : const Color(0xFFF3F4F6),
                  labelColor: isDark
                      ? const Color(0xFFD1D5DB)
                      : const Color(0xFF374151),
                ),
              ],
            ),
          ),
          Expanded(
            child: exams.isEmpty
                ? _emptyState(context)
                : ListView.builder(
                    padding: const EdgeInsets.only(top: 4, bottom: 12),
                    itemCount: exams.length,
                    itemBuilder: (context, index) {
                      final exam = exams[index];
                      return ExamCard(
                        exam: exam,
                        onTap: () {
                          Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder: (context) =>
                                  ExamDetailScreen(exam: exam),
                            ),
                          );
                        },
                      );
                    },
                  ),
          ),
        ],
      ),
      bottomNavigationBar: Container(
        decoration: BoxDecoration(
          color: topBottomBarColor,
          border: Border(
            top: BorderSide(
              color: isDark ? const Color(0xFF1E2533) : const Color(0xFFE5E7EB),
            ),
          ),
        ),
        child: BottomAppBar(
          color: topBottomBarColor,
          elevation: 0,
          surfaceTintColor: Colors.transparent,
          child: Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Icon(
                Icons.event_note_rounded,
                color: isDark
                    ? const Color(0xFF8C9EFF)
                    : const Color(0xFF3949AB),
              ),
              const SizedBox(width: 8),
              const Text(
                'Вкупно испити:',
                style: TextStyle(fontWeight: FontWeight.w600),
              ),
              const SizedBox(width: 10),
              Container(
                padding: const EdgeInsets.symmetric(
                  horizontal: 10,
                  vertical: 4,
                ),
                decoration: BoxDecoration(
                  color: isDark
                      ? const Color(0xFF25304D)
                      : const Color(0xFFEEF2FF),
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Text(
                  '${exams.length}',
                  style: TextStyle(
                    fontWeight: FontWeight.bold,
                    color: isDark
                        ? const Color(0xFFE0E7FF)
                        : const Color(0xFF1A237E),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _emptyState(BuildContext context) {
    return Center(
      child: Padding(
        padding: const EdgeInsets.all(24),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(
              Icons.event_busy_rounded,
              size: 48,
              color: Theme.of(context).colorScheme.primary,
            ),
            const SizedBox(height: 12),
            const Text(
              'Нема внесени испити',
              style: TextStyle(fontSize: 17, fontWeight: FontWeight.w600),
            ),
            const SizedBox(height: 6),
            const Text(
              'Додај испити во листата за да се прикаже распоредот.',
              textAlign: TextAlign.center,
            ),
          ],
        ),
      ),
    );
  }

  Widget _statItem({
    required String label,
    required int count,
    required Color color,
    required Color bgColor,
    required Color labelColor,
  }) {
    return Row(
      children: [
        Container(
          padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
          decoration: BoxDecoration(
            color: bgColor,
            borderRadius: BorderRadius.circular(10),
          ),
          child: Text(
            '$count',
            style: TextStyle(
              fontWeight: FontWeight.bold,
              fontSize: 15,
              color: color,
            ),
          ),
        ),
        const SizedBox(width: 8),
        Text(
          label,
          style: TextStyle(fontWeight: FontWeight.w600, color: labelColor),
        ),
      ],
    );
  }
}
