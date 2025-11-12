import 'package:flutter/material.dart';
import '../models/exam.dart';
import '../widgets/exam_card.dart';
import 'details.dart';

class ExamListScreen extends StatelessWidget {
  ExamListScreen({super.key});

  final List<Exam> exams = [
    Exam(
      id: 1,
      name: 'Мобилни информациски системи',
      dateTime: DateTime(2025, 12, 15, 9, 0),
      rooms: ['Lab2', 'Lab13'],
    ),
    Exam(
      id: 2,
      name: 'Веб базирани системи',
      dateTime: DateTime(2025, 11, 17, 10, 0),
      rooms: ['B.3.2'],
    ),
    Exam(
      id: 3,
      name: 'Веб програмирање',
      dateTime: DateTime(2025, 11, 18, 14, 0),
      rooms: ['200ab'],
    ),
    Exam(
      id: 4,
      name: 'Обработка на природните јазици',
      dateTime: DateTime(2025, 11, 20, 9, 30),
      rooms: ['200v'],
    ),
    Exam(
      id: 5,
      name: 'Социјални мрежи и медиуми',
      dateTime: DateTime(2025, 11, 23, 12, 0),
      rooms: ['AMF FINKI G'],
    ),
    Exam(
      id: 6,
      name: 'Континуирана интеграција и испорака',
      dateTime: DateTime(2025, 8, 27, 9, 0),
      rooms: ['B.1', 'B.2.1'],
    ),
    Exam(
      id: 7,
      name: 'Софтверски квалитет и тестирање',
      dateTime: DateTime(2025, 8, 30, 11, 0),
      rooms: ['B.2.2', 'B.3.1'],
    ),
    Exam(
      id: 8,
      name: 'Databases',
      dateTime: DateTime(2025, 9, 3, 10, 0),
      rooms: ['117', '213'],
    ),
    Exam(
      id: 9,
      name: 'Introduction to Data Science',
      dateTime: DateTime(2025, 9, 8, 13, 0),
      rooms: ['AMF TMF', '215'],
    ),
    Exam(
      id: 10,
      name: 'Напредно програмирање',
      dateTime: DateTime(2025, 9, 12, 9, 30),
      rooms: ['200v', 'Lab2'],
    ),
  ];


  @override
  Widget build(BuildContext context) {
    final List<Exam> sortedExams = List<Exam>.from(exams)
      ..sort((a, b) => a.dateTime.compareTo(b.dateTime));

    return Scaffold(
      appBar: AppBar(
        title: const Text('Распоред за испити - 221517'),
      ),
      body: Padding(
        padding: const EdgeInsets.only(top: 8, bottom: 8),
        child: GridView.builder(
          itemCount: sortedExams.length,
          gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
            crossAxisCount: 2,
            childAspectRatio: 0.8, // was 4/3 or similar; 0.8 = taller cells
            crossAxisSpacing: 8,
            mainAxisSpacing: 8,
          ),
          itemBuilder: (context, index) {
            final exam = sortedExams[index];

            return ExamCard(
              exam: exam,
              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (_) => ExamDetailScreen(exam: exam),
                  ),
                );
              },
            );
          },
        ),
      ),
      bottomNavigationBar: Container(
        padding: const EdgeInsets.all(12),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Chip(
              label: Text('Вкупно испити: ${exams.length}'),
            ),
          ],
        ),
      ),
    );
  }
}
