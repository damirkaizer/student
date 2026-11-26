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

  // Сохранение задания
  void saveTask() {
    if (subjectController.text.trim().isEmpty ||
        titleController.text.trim().isEmpty ||
        deadlineController.text.trim().isEmpty) {
      ScaffoldMessenger.of(context)
          .showSnackBar(const SnackBar(content: Text('Заполните все поля!')));

      return;
    }

    final task = Task(
      id: DateTime.now().microsecondsSinceEpoch.toString(),
      subject: subjectController.text.trim(),
      title: titleController.text.trim(),
      deadline: deadlineController.text.trim(),
    );

    Navigator.pop(context, task);
  }

  // Выбор даты
  Future<void> selectDate() async {
    final date = await showDatePicker(
      context: context,
      initialDate: DateTime.now(),
      firstDate: DateTime(2020),
      lastDate: DateTime(2100),
    );

    if (date != null) {
      setState(() {
        deadlineController.text =
            '${date.day.toString().padLeft(2, '0')}.'
            '${date.month.toString().padLeft(2, '0')}.'
            '${date.year}';
      });
    }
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

      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),

        child: Column(
          children: [
            const SizedBox(height: 20),

            const Icon(Icons.menu_book, size: 75, color: Color(0xFF6256D9)),

            const SizedBox(height: 25),

            // Дисциплина
            TextField(
              controller: subjectController,
              decoration: const InputDecoration(
                labelText: 'Название дисциплины',
                prefixIcon: Icon(Icons.school),
                border: OutlineInputBorder(),
              ),
            ),

            const SizedBox(height: 20),

            // Задание
            TextField(
              controller: titleController,
              decoration: const InputDecoration(
                labelText: 'Название задания',
                prefixIcon: Icon(Icons.assignment),
                border: OutlineInputBorder(),
              ),
            ),

            const SizedBox(height: 20),

            // Дедлайн
            TextField(
              controller: deadlineController,
              readOnly: true,
              onTap: selectDate,
              decoration: const InputDecoration(
                labelText: 'Дедлайн',
                prefixIcon: Icon(Icons.calendar_today),
                suffixIcon: Icon(Icons.date_range),
                border: OutlineInputBorder(),
              ),
            ),

            const SizedBox(height: 30),

            // Кнопка сохранения
            SizedBox(
              width: double.infinity,
              height: 55,
              child: ElevatedButton(
                onPressed: saveTask,
                style: ElevatedButton.styleFrom(
                  backgroundColor: const Color(0xFF6256D9),
                  foregroundColor: Colors.white,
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
