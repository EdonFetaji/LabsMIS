class Exam {
  final int id;
  final String name;
  final DateTime dateTime;
  final List<String> rooms;

  const Exam({
    required this.id,
    required this.name,
    required this.dateTime,
    required this.rooms,
  });

  factory Exam.fromJson(Map<String, dynamic> data) {
    return Exam(
      id: data['id'] as int,
      name: data['name'] as String,
      dateTime: DateTime.parse(data['dateTime'] as String),
      rooms: List<String>.from(data['rooms'] as List),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'name': name,
      'dateTime': dateTime.toIso8601String(),
      'rooms': rooms,
    };
  }
}

extension ExamStatus on Exam {
  bool get isPast => dateTime.isBefore(DateTime.now());
}
