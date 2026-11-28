import 'package:flutter/material.dart';
import '../models/exam.dart';

class ExamDetailsScreen extends StatelessWidget {
  final Exam exam;

  const ExamDetailsScreen({
    super.key,
    required this.exam,
  });

  @override
  Widget build(BuildContext context) {
    final Duration remaining =
    exam.dateTime.difference(DateTime.now());

    final bool isPast = remaining.isNegative;
    final int days = remaining.inDays;
    final int hours = remaining.inHours % 24;

    return Scaffold(
      appBar: AppBar(
        title: const Text('Детали за испит'),
        backgroundColor: Colors.indigo,
        foregroundColor: Colors.white,
      ),
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: Card(
          color: isPast
              ? Colors.red.shade50
              : Colors.green.shade50,
          elevation: 4,
          child: Padding(
            padding: const EdgeInsets.all(20),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  exam.subjectName,
                  style: const TextStyle(
                    fontSize: 24,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const Divider(height: 30),
                ListTile(
                  leading: const Icon(Icons.calendar_today),
                  title: const Text('Датум'),
                  subtitle: Text(
                    '${exam.dateTime.day}.${exam.dateTime.month}.${exam.dateTime.year}',
                  ),
                ),
                ListTile(
                  leading: const Icon(Icons.access_time),
                  title: const Text('Време'),
                  subtitle: Text(
                    '${exam.dateTime.hour.toString().padLeft(2, '0')}:${exam.dateTime.minute.toString().padLeft(2, '0')}',
                  ),
                ),
                ListTile(
                  leading: const Icon(Icons.location_on),
                  title: const Text('Простории'),
                  subtitle: Text(exam.rooms.join(', ')),
                ),
                const Divider(height: 30),
                const Text(
                  'Преостанато време:',
                  style: TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const SizedBox(height: 10),
                Text(
                  isPast
                      ? 'Испитот е поминат'
                      : '$days дена, $hours часа',
                  style: TextStyle(
                    fontSize: 22,
                    fontWeight: FontWeight.bold,
                    color: isPast
                        ? Colors.red
                        : Colors.green.shade800,
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}