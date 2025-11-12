import 'package:flutter/material.dart';
import '../models/exam.dart';

class ExamDetailScreen extends StatelessWidget {
  final Exam exam;

  const ExamDetailScreen({super.key, required this.exam});

  String _timeRemainingText() {
    final now = DateTime.now();
    Duration diff = exam.dateTime.difference(now);

    if (diff.isNegative) {
      return 'Испитот е поминат';
    }

    final int days = diff.inDays;
    final int hours = diff.inHours % 24;

    return '$days дена, $hours часа';
  }

  @override
  Widget build(BuildContext context) {
    final String dateStr =
        '${exam.dateTime.day.toString().padLeft(2, '0')}.'
        '${exam.dateTime.month.toString().padLeft(2, '0')}.'
        '${exam.dateTime.year}';
    final String timeStr =
        '${exam.dateTime.hour.toString().padLeft(2, '0')}:'
        '${exam.dateTime.minute.toString().padLeft(2, '0')}';

    final bool isPast = exam.isPast;
    final Color cardColor = isPast
        ? Colors.grey.shade300   // past exam
        : Colors.green.shade100; // future exam

    return Scaffold(
      appBar: AppBar(
        title: Text(exam.name),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Card(
          color: cardColor,
          child: Padding(
            padding: const EdgeInsets.all(16.0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  exam.name,
                  style: const TextStyle(
                    fontSize: 22,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const SizedBox(height: 16),
                Row(
                  children: [
                    const Icon(Icons.calendar_today),
                    const SizedBox(width: 8),
                    Text('Датум: $dateStr'),
                  ],
                ),
                const SizedBox(height: 8),
                Row(
                  children: [
                    const Icon(Icons.access_time),
                    const SizedBox(width: 8),
                    Text('Време: $timeStr'),
                  ],
                ),
                const SizedBox(height: 8),
                Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Icon(Icons.location_on),
                    const SizedBox(width: 8),
                    Expanded(
                      child: Text('Простории: ${exam.rooms.join(', ')}'),
                    ),
                  ],
                ),
                const SizedBox(height: 16),
                Row(
                  children: [
                    const Icon(Icons.hourglass_bottom),
                    const SizedBox(width: 8),
                    Text('Преостанато време: ${_timeRemainingText()}'),
                  ],
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
