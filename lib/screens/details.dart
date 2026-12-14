import 'package:material_ui/material_ui.dart';
import '../models/exam_model.dart';

class DetailsPage extends StatelessWidget {
  final Exam exam;

  const DetailsPage(
    {super.key, required this.exam});

  @override
  Widget build(BuildContext context) {
    final difference = exam.dateTime.difference(DateTime.now());

    final bool isPast = difference.isNegative;

    final int days = difference.inDays;
    final int hours = difference.inHours % 24;

    return Scaffold(
      backgroundColor: const Color(0xFFF9FBF7),

      appBar: AppBar(
        backgroundColor: const Color(0xFFE1EFE3),
        centerTitle: true,
        title: const Text(
          'Детали за испитот',
          style: TextStyle(
            fontSize: 20,
            fontWeight: FontWeight.bold,
            color: Color(0xFF203A30),
          ),
        ),
      ),

      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.all(22),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                exam.name,
                style: const TextStyle(
                  fontSize: 26,
                  fontWeight: FontWeight.bold,
                  color: Color(0xFF203A30),
                ),
              ),

              const SizedBox(height: 25),

              Row(
                children: [
                  const Icon(
                    Icons.calendar_today_outlined,
                    color: Color(0xFF285844),
                  ),
                  const SizedBox(width: 12),
                  Text(
                    '${exam.dateTime.day}.${exam.dateTime.month}.${exam.dateTime.year}',
                    style: const TextStyle(fontSize: 18),
                  ),
                ],
              ),

              const SizedBox(height: 15),

              Row(
                children: [
                  const Icon(
                    Icons.access_time,
                    color: Color(0xFF285844),
                  ),
                  const SizedBox(width: 12),
                  Text(
                    '${exam.dateTime.hour.toString().padLeft(2, '0')}:${exam.dateTime.minute.toString().padLeft(2, '0')}',
                    style: const TextStyle(fontSize: 18),
                  ),
                ],
              ),

              const SizedBox(height: 30),

              const Text(
                'Простории',
                style: TextStyle(
                  fontSize: 20,
                  fontWeight: FontWeight.bold,
                  color: Color(0xFF203A30),
                ),
              ),

              const SizedBox(height: 12),

              Wrap(
                spacing: 8,
                runSpacing: 8,
                children: exam.room.map((room) {
                  final bool isAssigned = room == exam.assignedRoom;

                  return Chip(
                    backgroundColor: isAssigned
                        ? const Color(0xFF285844)
                        : const Color(0xFFEDF1EA),

                    avatar: isAssigned
                        ? const Icon(
                            Icons.check,
                            color: Colors.white,
                            size: 18,
                          )
                        : null,

                    label: Text(
                      room,
                      style: TextStyle(
                        color: isAssigned
                            ? Colors.white
                            : const Color(0xFF203A30),
                      ),
                    ),

                    side: BorderSide.none,
                  );
                }).toList(),
              ),

              const SizedBox(height: 10),

              Text(
                'Твоја училница: ${exam.assignedRoom}',
                style: const TextStyle(
                  fontSize: 15,
                  fontStyle: FontStyle.italic,
                  color: Color(0xFF285844),
                ),
              ),

              const SizedBox(height: 35),

              if (isPast)
                Container(
                  width: double.infinity,
                  padding: const EdgeInsets.all(24),
                  decoration: BoxDecoration(
                    color: const Color(0xFFEDF1EA),
                    borderRadius: BorderRadius.circular(16),
                  ),
                  child: const Column(
                    children: [
                      Icon(
                        Icons.check_circle_outline,
                        size: 45,
                        color: Color(0xFF285844),
                      ),

                      SizedBox(height: 12),

                      Text(
                        'Испитот е веќе одржан',
                        textAlign: TextAlign.center,
                        style: TextStyle(
                          fontSize: 18,
                          fontWeight: FontWeight.bold,
                          color: Color(0xFF203A30),
                        ),
                      ),
                    ],
                  ),
                )
              else
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Text(
                      'Време до испитот',
                      style: TextStyle(
                        fontSize: 20,
                        fontWeight: FontWeight.bold,
                        color: Color(0xFF203A30),
                      ),
                    ),

                    const SizedBox(height: 16),

                    Row(
                      children: [
                        Expanded(
                          child: Container(
                            padding: const EdgeInsets.all(20),
                            decoration: BoxDecoration(
                              color: const Color(0xFFCFE9D8),
                              borderRadius: BorderRadius.circular(18),
                            ),
                            child: Column(
                              children: [
                                Text(
                                  '$days',
                                  style: const TextStyle(
                                    fontSize: 40,
                                    fontWeight: FontWeight.bold,
                                    color: Color(0xFF203A30),
                                  ),
                                ),

                                const Text(
                                  'дена',
                                  style: TextStyle(
                                    fontSize: 18,
                                    color: Color(0xFF285844),
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ),

                        const SizedBox(width: 16),

                        Expanded(
                          child: Container(
                            padding: const EdgeInsets.all(20),
                            decoration: BoxDecoration(
                              color: const Color(0xFFCFE9D8),
                              borderRadius: BorderRadius.circular(18),
                            ),
                            child: Column(
                              children: [
                                Text(
                                  '$hours',
                                  style: const TextStyle(
                                    fontSize: 40,
                                    fontWeight: FontWeight.bold,
                                    color: Color(0xFF203A30),
                                  ),
                                ),

                                const Text(
                                  'часа',
                                  style: TextStyle(
                                    fontSize: 18,
                                    color: Color(0xFF285844),
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ),
                      ],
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