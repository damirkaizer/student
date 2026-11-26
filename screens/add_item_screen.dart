import 'package:flutter/material.dart';

import '../models/item_model.dart';

class AddItemScreen extends StatefulWidget {
  const AddItemScreen({super.key});

  @override
  State<AddItemScreen> createState() => _AddItemScreenState();
}

class _AddItemScreenState extends State<AddItemScreen> {
  final subjectController = TextEditingController();
  final titleController = TextEditingController();
  final deadlineController = TextEditingController();

  void saveTask() {
    if (subjectController.text.isEmpty ||
        titleController.text.isEmpty ||
        deadlineController.text.isEmpty) {
      ScaffoldMessenger.of(context)
          .showSnackBar(const SnackBar(content: Text('Заполните все поля!')));

      return;
    }

    final newTask = Task(
      id: DateTime.now().millisecondsSinceEpoch,
      subject: subjectController.text,
      title: titleController.text,
      deadline: deadlineController.text,
    );

    Navigator.pop(context, newTask);
  }

  @override
  void dispose() {
    subjectController.dispose();
    titleController.dispose();
    deadlineController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF4F5FA),

      appBar: AppBar(
        title: const Text('Добавить задание'),
        backgroundColor: const Color(0xFF6256D9),
        foregroundColor: Colors.white,
      ),

      body: Padding(
        padding: const EdgeInsets.all(20),

        child: Column(
          children: [
            const SizedBox(height: 20),

            const Icon(Icons.menu_book, size: 70, color: Color(0xFF6256D9)),

            const SizedBox(height: 25),

            TextField(
              controller: subjectController,
              decoration: InputDecoration(
                labelText: 'Название дисциплины',
                prefixIcon: const Icon(Icons.school),
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(15),
                ),
              ),
            ),

            const SizedBox(height: 20),

            TextField(
              controller: titleController,
              decoration: InputDecoration(
                labelText: 'Название задания',
                prefixIcon: const Icon(Icons.assignment),
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(15),
                ),
              ),
            ),

            const SizedBox(height: 20),

            TextField(
              controller: deadlineController,
              decoration: InputDecoration(
                labelText: 'Дедлайн (например, 28.11.2026)',
                prefixIcon: const Icon(Icons.calendar_today),
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(15),
                ),
              ),
            ),

            const SizedBox(height: 30),

            SizedBox(
              width: double.infinity,
              height: 55,

              child: ElevatedButton(
                onPressed: saveTask,

                style: ElevatedButton.styleFrom(
                  backgroundColor: const Color(0xFF6256D9),
                  foregroundColor: Colors.white,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(15),
                  ),
                ),

                child: const Text('Сохранить', style: TextStyle(fontSize: 18)),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
