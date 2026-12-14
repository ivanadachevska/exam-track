import 'package:material_ui/material_ui.dart';
import '../models/exam_model.dart';
import '../widgets/exam_list.dart';

class Home extends StatelessWidget {
  const Home({super.key});

  @override
  Widget build(BuildContext context) {
    final List<Exam> exams = [
      Exam(
        name: 'Калкулус',
        dateTime: DateTime(2027, 1, 25, 10, 0),
        room: ['223', '225', 'АМФ на МФ'],
        assignedRoom: '223',
      ),
      Exam(
        name: 'Напредно програмирање',
        dateTime: DateTime(2027, 1, 12, 12, 0),
        room: ['Лаб. 138', 'Лаб. 215', 'Лаб. 200а'],
        assignedRoom: 'Лаб. 138',
      ),
      Exam(
        name: 'Бази на податоци',
        dateTime: DateTime(2026, 11, 14, 9, 0),
        room: ['Лаб. 138', 'Лаб. 200а', 'Лаб. 3'],
        assignedRoom: 'Лаб. 200а',
      ),
      Exam(
        name: 'Вовед во науката за податоци',
        dateTime: DateTime(2027, 1, 28, 14, 30),
        room: ['Лаб. 215', 'Лаб. 200а'],
        assignedRoom: 'Лаб. 215',
      ),
      Exam(
        name: 'Веројатност и статистика',
        dateTime: DateTime(2026, 11, 17, 10, 0),
        room: ['АМФ на МФ', '223', '225'],
        assignedRoom: '225',
      ),
      Exam(
        name: 'Мобилни информациски системи',
        dateTime: DateTime(2026, 12, 18, 12, 0),
        room: ['Лаб. 138', 'Лаб. 215'],
        assignedRoom: 'Лаб. 215',
      ),
      Exam(
        name: 'Дизајн и архитектура на софтвер',
        dateTime: DateTime(2026, 11, 20, 13, 0),
        room: ['Лаб. 200а', 'Лаб. 200c'],
        assignedRoom: 'Лаб. 200а',
      ),
      Exam(
        name: 'Алгоритми и податочни структури',
        dateTime: DateTime(2027, 2, 3, 8, 30),
        room: ['Лаб. 13', 'Лаб. 2', 'Лаб. 3'],
        assignedRoom: 'Лаб. 13',
      ),
      Exam(
        name: 'Структурно програмирање',
        dateTime: DateTime(2026, 11, 12, 8, 0),
        room: ['Лаб. 138', 'Лаб. 215'],
        assignedRoom: 'Лаб. 138',
      ),
      Exam(
        name: 'Софтверски квалитет и тестирање',
        dateTime: DateTime(2027, 1, 22, 11, 0),
        room: ['Лаб. 200а', 'Лаб. 3'],
        assignedRoom: 'Лаб. 3',
      ),
      Exam(
        name: 'Интегрирани системи',
        dateTime: DateTime(2027, 1, 15, 15, 0),
        room: ['Лаб. 215', 'Лаб. 138'],
        assignedRoom: 'Лаб. 215',
      ),
      Exam(
        name: 'Дискретни структури 1',
        dateTime: DateTime(2026, 11, 19, 16, 0),
        room: ['Барака 2.2', 'Барака 3.2'],
        assignedRoom: 'Барака 2.2',
      ),
      Exam(
        name: 'Напредни бази на податоци',
        dateTime: DateTime(2027, 1, 19, 10, 0),
        room: ['Лаб. 138', 'Лаб. 215'],
        assignedRoom: 'Лаб. 138',
      ),
      Exam(
        name: 'Дизајн на интеракцијата човек-компјутер',
        dateTime: DateTime(2026, 11, 16, 12, 30),
        room: ['Барака 2.2', 'Барака 3.2'],
        assignedRoom: 'Барака 3.2',
      ),
      Exam(
        name: 'Обработка на природните јазици',
        dateTime: DateTime(2027, 1, 26, 14, 0),
        room: ['Лаб. 200а', 'Лаб. 200c'],
        assignedRoom: 'Лаб. 200c',
      ),
      Exam(
        name: 'Оперативни системи',
        dateTime: DateTime(2026, 11, 18, 9, 0),
        room: ['Лаб. 138', 'Лаб. 215', 'Лаб. 13'],
        assignedRoom: 'Лаб. 13',
      ),
      Exam(
        name: 'Компјутерски мрежи и безбедност',
        dateTime: DateTime(2027, 2, 5, 11, 30),
        room: ['Лаб. 200а', 'Лаб. 3'],
        assignedRoom: 'Лаб. 200а',
      ),
      Exam(
        name: 'Објектно-ориентирано програмирање',
        dateTime: DateTime(2026, 11, 13, 8, 0),
        room: ['Лаб. 138', 'Лаб. 215', 'Лаб. 200а'],
        assignedRoom: 'Лаб. 215',
      ),
      Exam(
        name: 'Веб програмирање',
        dateTime: DateTime(2027, 1, 29, 13, 0),
        room: ['Лаб. 215', 'Лаб. 200c'],
        assignedRoom: 'Лаб. 200c',
      ),
      Exam(
        name: 'Софтверско инженерство',
        dateTime: DateTime(2026, 11, 21, 15, 0),
        room: ['АМФ на МФ', '223', '225'],
        assignedRoom: 'АМФ на МФ',
      ),
      Exam(
        name: 'Вештачка интелигенција',
        dateTime: DateTime(2027, 2, 8, 10, 30),
        room: ['Лаб. 13', 'Лаб. 2', 'Лаб. 3'],
        assignedRoom: 'Лаб. 2',
      ),
      Exam(
        name: 'Компјутерска архитектура и организација',
        dateTime: DateTime(2027, 2, 10, 16, 0),
        room: ['АМФ на МФ', 'Барака 2.2'],
        assignedRoom: 'Барака 2.2',
      ),
    ];

    exams.sort((a, b) => a.dateTime.compareTo(b.dateTime));

    return Scaffold(
      backgroundColor: const Color(0xFFF9FBF7),

      appBar: AppBar(
        backgroundColor: const Color(0xFFE1EFE3),
        centerTitle: true,
        title: const Text(
          'Распоред за испити - 231077',
          style: TextStyle(
            fontSize: 20,
            fontWeight: FontWeight.bold,
            color: Color(0xFF203A30),
          ),
        ),
      ),

      body: ExamList(exams: exams),

      bottomNavigationBar: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              const Text(
                'Вкупно испити:',
                style: TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                  color: Color(0xFF203A30),
                ),
              ),

              const SizedBox(width: 10),

              Badge(
                backgroundColor: const Color(0xFF285844),
                textColor: Colors.white,
                largeSize: 30,
                label: Text(
                  '${exams.length}',
                  style: const TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.bold,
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