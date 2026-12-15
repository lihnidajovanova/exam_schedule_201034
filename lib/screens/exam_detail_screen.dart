import 'package:flutter/material.dart';

import '../models/exam.dart';
import '../utils/exam_appearance.dart';

class ExamDetailScreen extends StatelessWidget {
  final Exam exam;

  const ExamDetailScreen({super.key, required this.exam});

  @override
  Widget build(BuildContext context) {
    final bool isDark = Theme.of(context).brightness == Brightness.dark;
    final dateStr = ExamAppearance.formatDate(exam.dateTime);
    final timeStr = ExamAppearance.formatTime(exam.dateTime);
    final bool isPast = exam.isPast;

    final Color surfaceCard = isDark ? const Color(0xFF171D28) : Colors.white;
    final Color surfaceBorder = isDark
        ? const Color(0xFF283040)
        : const Color(0xFFE0E4EE);
    final Color accentIcon = isDark
        ? const Color(0xFF8C9EFF)
        : const Color(0xFF3949AB);
    final Color titleColor = isDark
        ? const Color(0xFFE0E7FF)
        : const Color(0xFF1A237E);
    final Color labelColor = isDark
        ? const Color(0xFF9CA3AF)
        : const Color(0xFF4B5563);
    final Color valueColor = isDark
        ? const Color(0xFFF3F4F6)
        : const Color(0xFF111827);

    final Color bannerBg = isPast
        ? (isDark ? const Color(0xFF222936) : const Color(0xFFECEEF2))
        : (isDark ? const Color(0xFF133834) : const Color(0xFFE0F2F1));
    final Color bannerFg = isPast
        ? (isDark ? const Color(0xFF9CA3AF) : const Color(0xFF4B5563))
        : (isDark ? const Color(0xFF64FFDA) : const Color(0xFF00695C));

    final Color countdownBg = isPast
        ? (isDark ? const Color(0xFF161B24) : const Color(0xFFECEEF2))
        : (isDark ? const Color(0xFF1B2230) : const Color(0xFFEEF2FF));
    final Color countdownBorder = isPast
        ? (isDark ? const Color(0xFF262F3F) : const Color(0xFFD5D9E2))
        : (isDark ? const Color(0xFF334166) : const Color(0xFFC5CAE9));

    return Scaffold(
      appBar: AppBar(title: const Text('Детали за испит')),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(18),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(18),
              decoration: BoxDecoration(
                color: surfaceCard,
                borderRadius: BorderRadius.circular(18),
                border: Border.all(color: surfaceBorder),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 10,
                      vertical: 4,
                    ),
                    decoration: BoxDecoration(
                      color: bannerBg,
                      borderRadius: BorderRadius.circular(20),
                    ),
                    child: Text(
                      isPast ? 'Положен испит' : 'Претстоен испит',
                      style: TextStyle(
                        fontSize: 12.5,
                        fontWeight: FontWeight.w600,
                        color: bannerFg,
                      ),
                    ),
                  ),
                  const SizedBox(height: 12),
                  Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Padding(
                        padding: const EdgeInsets.only(top: 2),
                        child: Icon(
                          ExamAppearance.iconForSubject(exam.subjectName),
                          color: accentIcon,
                          size: 26,
                        ),
                      ),
                      const SizedBox(width: 10),
                      Expanded(
                        child: Text(
                          exam.subjectName,
                          style: TextStyle(
                            fontSize: 22,
                            fontWeight: FontWeight.bold,
                            color: titleColor,
                          ),
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
            const SizedBox(height: 16),
            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(18),
              decoration: BoxDecoration(
                color: surfaceCard,
                borderRadius: BorderRadius.circular(18),
                border: Border.all(color: surfaceBorder),
              ),
              child: Column(
                children: [
                  _detailRow(
                    Icons.calendar_month_rounded,
                    'Датум',
                    dateStr,
                    accentIcon,
                    labelColor,
                    valueColor,
                  ),
                  const Padding(
                    padding: EdgeInsets.symmetric(vertical: 12),
                    child: Divider(height: 1),
                  ),
                  _detailRow(
                    Icons.access_time_rounded,
                    'Време',
                    timeStr,
                    accentIcon,
                    labelColor,
                    valueColor,
                  ),
                  const Padding(
                    padding: EdgeInsets.symmetric(vertical: 12),
                    child: Divider(height: 1),
                  ),
                  _detailRow(
                    Icons.meeting_room_rounded,
                    'Простории',
                    exam.rooms.join(', '),
                    accentIcon,
                    labelColor,
                    valueColor,
                  ),
                ],
              ),
            ),
            const SizedBox(height: 18),
            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: countdownBg,
                borderRadius: BorderRadius.circular(16),
                border: Border.all(color: countdownBorder),
              ),
              child: Row(
                children: [
                  Icon(
                    isPast
                        ? Icons.history_rounded
                        : Icons.hourglass_bottom_rounded,
                    color: isPast ? labelColor : accentIcon,
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: Text(
                      isPast
                          ? exam.timeRemainingFormatted
                          : 'Преостанато време: ${exam.timeRemainingFormatted}',
                      style: TextStyle(
                        fontSize: 15.5,
                        fontWeight: FontWeight.w600,
                        color: isPast ? valueColor : titleColor,
                      ),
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

  Widget _detailRow(
    IconData icon,
    String label,
    String value,
    Color iconColor,
    Color labelColor,
    Color valueColor,
  ) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Icon(icon, size: 20, color: iconColor),
        const SizedBox(width: 12),
        SizedBox(
          width: 90,
          child: Text(
            '$label:',
            style: TextStyle(fontWeight: FontWeight.w600, color: labelColor),
          ),
        ),
        Expanded(
          child: Text(
            value,
            style: TextStyle(fontWeight: FontWeight.w600, color: valueColor),
          ),
        ),
      ],
    );
  }
}
