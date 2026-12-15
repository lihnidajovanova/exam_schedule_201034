import '../models/exam.dart';

/// static (hardcoded) list of exams used in the application.
/// The dates are mixed (some in the past, some in the future) to
/// demonstrate the difference in colors and the calculation of the remaining time.

class ExamData {
  static List<Exam> getExams() {
    return [
      Exam(
        subjectName: 'Мобилни информациски системи',
        dateTime: DateTime(2026, 12, 18, 10, 0),
        rooms: ['Лаб. 215', 'Лаб. 200АБ'],
      ),
      Exam(
        subjectName: 'Оперативни системи',
        dateTime: DateTime(2026, 12, 20, 9, 0),
        rooms: ['Лаб. 12'],
      ),
      Exam(
        subjectName: 'Дигитална обработка на слика',
        dateTime: DateTime(2026, 12, 22, 12, 30),
        rooms: ['Лаб. 13'],
      ),
      Exam(
        subjectName: 'Софтверски квалитет и тестирање',
        dateTime: DateTime(2026, 12, 23, 14, 0),
        rooms: ['Лаб. 215', 'Лаб. 200АБ', 'Лаб. 200В'],
      ),
      Exam(
        subjectName: 'Вештачка интелигенција',
        dateTime: DateTime(2027, 1, 10, 8, 30),
        rooms: ['Лаб. 117'],
      ),
      Exam(
        subjectName: 'Бази на податоци',
        dateTime: DateTime(2027, 1, 12, 10, 0),
        rooms: ['Лаб. 138'],
      ),
      Exam(
        subjectName: 'Веб програмирање',
        dateTime: DateTime(2027, 1, 14, 9, 0),
        rooms: ['Лаб. 138', 'Лаб. 117'],
      ),
      Exam(
        subjectName: 'Компјутерски мрежи и безбедност',
        dateTime: DateTime(2026, 11, 5, 11, 0),
        rooms: ['Лаб. 117'],
      ),
      Exam(
        subjectName: 'Мултимедијални технологии',
        dateTime: DateTime(2026, 10, 15, 10, 0),
        rooms: ['Лаб. 2'],
      ),
      Exam(
        subjectName: 'Дискретна математика',
        dateTime: DateTime(2026, 9, 20, 9, 30),
        rooms: ['Лаб. 2'],
      ),
      Exam(
        subjectName: 'Вовед во наука на податоци',
        dateTime: DateTime(2027, 1, 20, 13, 0),
        rooms: ['Лаб. 3'],
      ),
    ];
  }
}
