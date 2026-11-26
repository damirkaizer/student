class Task {
  final String id;
  final String subject;
  final String title;
  final String deadline;
  bool isCompleted;

  Task({
    required this.id,
    required this.subject,
    required this.title,
    required this.deadline,
    this.isCompleted = false,
  });

  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'subject': subject,
      'title': title,
      'deadline': deadline,
      'isCompleted': isCompleted,
    };
  }

  factory Task.fromMap(Map<String, dynamic> map) {
    return Task(
      id: map['id'].toString(),
      subject: map['subject'] ?? '',
      title: map['title'] ?? '',
      deadline: map['deadline'] ?? '',
      isCompleted: map['isCompleted'] ?? false,
    );
  }
}
