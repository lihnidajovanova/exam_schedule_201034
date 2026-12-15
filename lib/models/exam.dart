class Exam {
  final String subjectName;
  final DateTime dateTime;
  final List<String> rooms;

  Exam({
    required this.subjectName,
    required this.dateTime,
    required this.rooms,
  });

  /// return true if the exam has already been passed (relative to the moment of the call)
  bool get isPast => dateTime.isBefore(DateTime.now());

  /// the difference between now and the exam date, format: "X days, Y hours"
  /// if the exam has been passed, return how much time has passed. format: "X days, Y hours ago"
  String get timeRemainingFormatted {
    final now = DateTime.now();
    final difference = dateTime.difference(now);

    if (difference.isNegative) {
      final passed = now.difference(dateTime);
      final days = passed.inDays;
      final hours = passed.inHours % 24;
      return 'Помина пред $days дена, $hours часа';
    } else {
      final days = difference.inDays;
      final hours = difference.inHours % 24;
      return '$days дена, $hours часа';
    }
  }
}
