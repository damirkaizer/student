import 'package:flutter/material.dart';

import '../models/item_model.dart';

class DetailScreen extends StatelessWidget {
  final Task task;

  const DetailScreen({super.key, required this.task});

  Widget infoItem(String label, String value, IconData icon) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 12),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Icon(icon, color: const Color(0xFF6256D9), size: 26),

          const SizedBox(width: 15),

          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  label,
                  style: const TextStyle(color: Colors.grey, fontSize: 14),
                ),

                const SizedBox(height: 5),

                Text(
                  value,
                  style: const TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF4F5FA),

      appBar: AppBar(
        title: const Text('Информация о задании'),
        backgroundColor: const Color(0xFF6256D9),
        foregroundColor: Colors.white,
      ),

      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),

        child: Column(
          children: [
            const SizedBox(height: 20),

            Card(
              elevation: 4,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(20),
              ),

              child: Padding(
                padding: const EdgeInsets.all(25),

                child: Column(
                  children: [
                    const Icon(
                      Icons.assignment,
                      size: 75,
                      color: Color(0xFF6256D9),
                    ),

                    const SizedBox(height: 25),

                    infoItem('Дисциплина', task.subject, Icons.school),

                    const Divider(),

                    infoItem('Название задания', task.title, Icons.menu_book),

                    const Divider(),

                    infoItem('Дедлайн', task.deadline, Icons.calendar_today),

                    const Divider(),

                    infoItem(
                      'Статус',
                      task.isCompleted ? 'Выполнено' : 'Не выполнено',
                      task.isCompleted
                          ? Icons.check_circle
                          : Icons.pending_actions,
                    ),
                  ],
                ),
              ),
            ),

            const SizedBox(height: 30),

            SizedBox(
              width: double.infinity,
              height: 55,

              child: ElevatedButton.icon(
                onPressed: () {
                  Navigator.pop(context, true);
                },

                icon: const Icon(Icons.delete),

                label: const Text(
                  'Удалить задание',
                  style: TextStyle(fontSize: 17),
                ),

                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.red,
                  foregroundColor: Colors.white,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
