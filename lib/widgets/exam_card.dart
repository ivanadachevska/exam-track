import 'package:material_ui/material_ui.dart';
import '../models/exam_model.dart';

class ExamCard extends StatelessWidget {
  final Exam exam;

  const ExamCard({super.key, required this.exam});

  @override
  Widget build(BuildContext context) {
    final bool isPast = exam.dateTime.isBefore(DateTime.now());

    return GestureDetector(
      onTap: () {
        Navigator.pushNamed(
          context,
          '/details',
          arguments: exam,
        );
      },
      child: Card(
        color: isPast
            ? const Color(0xFFEDF1EA)
            : const Color(0xFFCFE9D8),
        elevation: 1,
        margin: const EdgeInsets.symmetric(
          horizontal: 14,
          vertical: 6,
        ),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(16),
        ),
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Row(
            children: [
              Column(
                children: [
                  const Icon(
                    Icons.calendar_today_outlined,
                    color: Color(0xFF285844),
                    size: 20,
                  ),

                  const SizedBox(height: 6),

                  Text(
                    '${exam.dateTime.day}.${exam.dateTime.month}',
                    style: const TextStyle(
                      fontSize: 22,
                      fontWeight: FontWeight.bold,
                      color: Color(0xFF203A30),
                    ),
                  ),

                  Text(
                    '${exam.dateTime.year}',
                    style: const TextStyle(
                      fontSize: 14,
                      color: Color(0xFF285844),
                    ),
                  ),
                ],
              ),

              const SizedBox(width: 14),

              Container(
                width: 2,
                height: 85,
                color: const Color(0xFF79A58B),
              ),

              const SizedBox(width: 14),

              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      exam.name,
                      style: const TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                        color: Color(0xFF203A30),
                      ),
                    ),

                    const SizedBox(height: 8),

                    Row(
                      children: [
                        const Icon(
                          Icons.access_time,
                          size: 18,
                          color: Color(0xFF285844),
                        ),
                        const SizedBox(width: 6),
                        Text(
                          '${exam.dateTime.hour.toString().padLeft(2, '0')}:${exam.dateTime.minute.toString().padLeft(2, '0')}',
                          style: const TextStyle(fontSize: 15),
                        ),
                      ],
                    ),

                    const SizedBox(height: 6),

                    Row(
                      children: [
                        const Icon(
                          Icons.location_on_outlined,
                          size: 18,
                          color: Color(0xFF285844),
                        ),
                        const SizedBox(width: 6),
                        Expanded(
                          child: Text(
                            exam.room.join(', '),
                            style: const TextStyle(fontSize: 14),
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),

              const Icon(
                Icons.chevron_right,
                color: Color(0xFF285844),
              ),
            ],
          ),
        ),
      ),
    );
  }
}