class Task {
  final int id;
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
}
