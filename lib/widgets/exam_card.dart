import 'package:flutter/material.dart';

import '../models/exam.dart';
import '../utils/exam_appearance.dart';

class ExamCard extends StatelessWidget {
  final Exam exam;
  final VoidCallback onTap;

  const ExamCard({super.key, required this.exam, required this.onTap});

  @override
  Widget build(BuildContext context) {
    final bool isPast = exam.isPast;
    final bool isDark = Theme.of(context).brightness == Brightness.dark;

    final Color cardColor = isPast
        ? (isDark ? const Color(0xFF161B24) : const Color(0xFFECEEF2))
        : (isDark ? const Color(0xFF1B2230) : Colors.white);

    final Color borderColor = isPast
        ? (isDark ? const Color(0xFF262F3F) : const Color(0xFFD5D9E2))
        : (isDark ? const Color(0xFF334166) : const Color(0xFFC5CAE9));

    final Color primaryAccent = isPast
        ? (isDark ? const Color(0xFF9CA3AF) : const Color(0xFF6B7280))
        : (isDark ? const Color(0xFF8C9EFF) : const Color(0xFF3949AB));

    final Color titleColor = isPast
        ? (isDark ? const Color(0xFF9CA3AF) : const Color(0xFF4B5563))
        : (isDark ? const Color(0xFFE0E7FF) : const Color(0xFF1A237E));

    final Color iconBoxBg = isPast
        ? (isDark ? const Color(0xFF222936) : const Color(0xFFE2E6EC))
        : (isDark ? const Color(0xFF25304D) : const Color(0xFFEEF2FF));

    final Color badgeBg = isPast
        ? (isDark ? const Color(0xFF232934) : const Color(0xFFE2E6EC))
        : (isDark ? const Color(0xFF133834) : const Color(0xFFE0F2F1));

    final Color badgeFg = isPast
        ? (isDark ? const Color(0xFF9CA3AF) : const Color(0xFF4B5563))
        : (isDark ? const Color(0xFF64FFDA) : const Color(0xFF00695C));

    final Color roomBg = isPast
        ? (isDark ? const Color(0xFF222936) : const Color(0xFFE2E6EC))
        : (isDark ? const Color(0xFF222B42) : const Color(0xFFF3F5FF));

    final Color roomFg = isPast
        ? (isDark ? const Color(0xFF9CA3AF) : const Color(0xFF4B5563))
        : (isDark ? const Color(0xFFC5CAE9) : const Color(0xFF283593));

    final dateString = ExamAppearance.formatDate(exam.dateTime);
    final timeString = ExamAppearance.formatTime(exam.dateTime);
    final subjectIcon = ExamAppearance.iconForSubject(exam.subjectName);

    return Card(
      color: cardColor,
      margin: const EdgeInsets.symmetric(horizontal: 14, vertical: 6),
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(16),
        side: BorderSide(color: borderColor, width: 1.2),
      ),
      child: InkWell(
        borderRadius: BorderRadius.circular(16),
        onTap: onTap,
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Container(
                    padding: const EdgeInsets.all(10),
                    decoration: BoxDecoration(
                      color: iconBoxBg,
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: Icon(subjectIcon, color: primaryAccent, size: 22),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          exam.subjectName,
                          style: TextStyle(
                            fontSize: 17,
                            fontWeight: FontWeight.w700,
                            color: titleColor,
                            decoration: isPast
                                ? TextDecoration.lineThrough
                                : null,
                          ),
                        ),
                        const SizedBox(height: 6),
                        Container(
                          padding: const EdgeInsets.symmetric(
                            horizontal: 10,
                            vertical: 3,
                          ),
                          decoration: BoxDecoration(
                            color: badgeBg,
                            borderRadius: BorderRadius.circular(20),
                          ),
                          child: Row(
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              Icon(
                                isPast
                                    ? Icons.check_circle_outline_rounded
                                    : Icons.upcoming_rounded,
                                size: 13,
                                color: badgeFg,
                              ),
                              const SizedBox(width: 5),
                              Text(
                                isPast ? 'Положен' : 'Претстоен',
                                style: TextStyle(
                                  fontSize: 12,
                                  fontWeight: FontWeight.w600,
                                  color: badgeFg,
                                ),
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ),
                  Icon(Icons.chevron_right_rounded, color: primaryAccent),
                ],
              ),
              const SizedBox(height: 14),
              const Divider(height: 1),
              const SizedBox(height: 12),
              Wrap(
                spacing: 16,
                runSpacing: 8,
                children: [
                  Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Icon(
                        Icons.calendar_month_rounded,
                        size: 17,
                        color: primaryAccent,
                      ),
                      const SizedBox(width: 6),
                      Text(
                        dateString,
                        style: const TextStyle(fontWeight: FontWeight.w500),
                      ),
                    ],
                  ),
                  Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Icon(
                        Icons.schedule_rounded,
                        size: 17,
                        color: primaryAccent,
                      ),
                      const SizedBox(width: 6),
                      Text(
                        'во $timeString',
                        style: const TextStyle(fontWeight: FontWeight.w500),
                      ),
                    ],
                  ),
                ],
              ),
              const SizedBox(height: 10),
              Wrap(
                spacing: 6,
                runSpacing: 6,
                crossAxisAlignment: WrapCrossAlignment.center,
                children: [
                  Icon(
                    Icons.meeting_room_rounded,
                    size: 17,
                    color: primaryAccent,
                  ),
                  ...exam.rooms.map(
                    (room) => Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 9,
                        vertical: 4,
                      ),
                      decoration: BoxDecoration(
                        color: roomBg,
                        borderRadius: BorderRadius.circular(8),
                      ),
                      child: Text(
                        room,
                        style: TextStyle(
                          fontSize: 12.5,
                          fontWeight: FontWeight.w500,
                          color: roomFg,
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}
