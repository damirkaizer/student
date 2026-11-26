import 'package:flutter/material.dart';

import '../models/item_model.dart';

class DetailScreen extends StatelessWidget {
  final Task task;

  const DetailScreen({super.key, required this.task});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF4F5FA),

      appBar: AppBar(
        title: const Text('Информация о задании'),
        backgroundColor: const Color(0xFF6256D9),
        foregroundColor: Colors.white,
      ),

      body: Padding(
        padding: const EdgeInsets.all(20),

        child: Column(
          children: [
            const SizedBox(height: 30),

            Card(
              elevation: 4,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(20),
              ),

              child: Padding(
                padding: const EdgeInsets.all(25),

                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Center(
                      child: Icon(
                        Icons.assignment,
                        size: 65,
                        color: Color(0xFF6256D9),
                      ),
                    ),

                    const SizedBox(height: 25),

                    const Text(
                      'Дисциплина:',
                      style: TextStyle(color: Colors.grey, fontSize: 14),
                    ),

                    Text(
                      task.subject,
                      style: const TextStyle(
                        fontSize: 20,
                        fontWeight: FontWeight.bold,
                      ),
                    ),

                    const Divider(height: 30),

                    const Text(
                      'Название задания:',
                      style: TextStyle(color: Colors.grey),
                    ),

                    Text(
                      task.title,
                      style: const TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.w500,
                      ),
                    ),

                    const Divider(height: 30),

                    const Text(
                      'Дедлайн:',
                      style: TextStyle(color: Colors.grey),
                    ),

                    Text(
                      task.deadline,
                      style: const TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.w500,
                      ),
                    ),

                    const Divider(height: 30),

                    const Text('Статус:', style: TextStyle(color: Colors.grey)),

                    Row(
                      children: [
                        Icon(
                          task.isCompleted
                              ? Icons.check_circle
                              : Icons.pending_actions,
                          color: task.isCompleted
                              ? Colors.green
                              : Colors.orange,
                        ),

                        const SizedBox(width: 10),

                        Text(
                          task.isCompleted ? 'Выполнено' : 'Не выполнено',
                          style: const TextStyle(fontSize: 17),
                        ),
                      ],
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
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(15),
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
