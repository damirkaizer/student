import 'package:flutter/material.dart';

import '../models/item_model.dart';
import 'add_item_screen.dart';
import 'detail_screen.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  List<Task> tasks = [
    Task(
      id: 1,
      subject: 'Высшая математика',
      title: 'Решить задачи по линейному программированию',
      deadline: '28.11.2026',
    ),
    Task(
      id: 2,
      subject: 'Программирование',
      title: 'Создать Flutter приложение для себя',
      deadline: '30.11.2026',
    ),
    Task(
      id: 3,
      subject: 'История',
      title: 'Подготовить презентацию на тему "Доисторические войны"',
      deadline: '02.12.2026',
    ),
    Task(
      id: 4,
      subject: 'Английский язык',
      title: 'Выучить новые слова и повторить текст для рассказа',
      deadline: '05.12.2026',
    ),
    Task(
      id: 5,
      subject: 'Физика',
      title: 'Выполнить лабораторную работу',
      deadline: '07.12.2026',
    ),
  ];

  int get completedTasks => tasks.where((task) => task.isCompleted).length;

  void addTask() async {
    final newTask = await Navigator.push<Task>(
      context,
      MaterialPageRoute(builder: (context) => const AddItemScreen()),
    );

    if (newTask != null) {
      setState(() {
        tasks.add(newTask);
      });
    }
  }

  void openDetails(Task task) async {
    final result = await Navigator.push<bool>(
      context,
      MaterialPageRoute(builder: (context) => DetailScreen(task: task)),
    );

    if (result == true) {
      setState(() {
        tasks.remove(task);
      });
    } else {
      setState(() {});
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF4F5FA),

      appBar: AppBar(
        title: const Text(
          'Study Planner',
          style: TextStyle(fontWeight: FontWeight.bold),
        ),
        backgroundColor: const Color(0xFF6256D9),
        foregroundColor: Colors.white,
        centerTitle: true,
      ),

      body: Column(
        children: [
          // Статистика
          Container(
            width: double.infinity,
            margin: const EdgeInsets.all(16),
            padding: const EdgeInsets.all(20),
            decoration: BoxDecoration(
              gradient: const LinearGradient(
                colors: [Color(0xFF6256D9), Color(0xFF9286F5)],
              ),
              borderRadius: BorderRadius.circular(20),
            ),

            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text(
                  'Мой учебный план',
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 20,
                    fontWeight: FontWeight.bold,
                  ),
                ),

                const SizedBox(height: 12),

                Text(
                  'Всего заданий: ${tasks.length}',
                  style: const TextStyle(color: Colors.white, fontSize: 16),
                ),

                Text(
                  'Выполнено: $completedTasks',
                  style: const TextStyle(color: Colors.white, fontSize: 16),
                ),

                const SizedBox(height: 12),

                LinearProgressIndicator(
                  value: tasks.isEmpty ? 0 : completedTasks / tasks.length,
                  backgroundColor: Colors.white30,
                  color: Colors.white,
                  minHeight: 8,
                  borderRadius: BorderRadius.circular(10),
                ),
              ],
            ),
          ),

          const Padding(
            padding: EdgeInsets.symmetric(horizontal: 16),
            child: Align(
              alignment: Alignment.centerLeft,
              child: Text(
                'Мои задания',
                style: TextStyle(fontSize: 21, fontWeight: FontWeight.bold),
              ),
            ),
          ),

          const SizedBox(height: 10),

          // Список заданий
          Expanded(
            child: ListView.builder(
              itemCount: tasks.length,

              itemBuilder: (context, index) {
                final task = tasks[index];

                return Card(
                  margin: const EdgeInsets.symmetric(
                    horizontal: 16,
                    vertical: 6,
                  ),
                  elevation: 2,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(15),
                  ),

                  child: ListTile(
                    onTap: () => openDetails(task),

                    leading: Checkbox(
                      value: task.isCompleted,
                      activeColor: const Color(0xFF6256D9),

                      onChanged: (value) {
                        setState(() {
                          task.isCompleted = value!;
                        });
                      },
                    ),

                    title: Text(
                      task.subject,
                      style: const TextStyle(
                        fontWeight: FontWeight.bold,
                        fontSize: 16,
                      ),
                    ),

                    subtitle: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          task.title,
                          style: TextStyle(
                            decoration: task.isCompleted
                                ? TextDecoration.lineThrough
                                : TextDecoration.none,
                          ),
                        ),

                        const SizedBox(height: 5),

                        Row(
                          children: [
                            const Icon(
                              Icons.calendar_month,
                              size: 15,
                              color: Colors.grey,
                            ),
                            const SizedBox(width: 5),
                            Text('Дедлайн: ${task.deadline}'),
                          ],
                        ),
                      ],
                    ),

                    trailing: const Icon(Icons.arrow_forward_ios, size: 16),
                  ),
                );
              },
            ),
          ),
        ],
      ),

      // Кнопка добавления
      floatingActionButton: FloatingActionButton(
        onPressed: addTask,
        backgroundColor: const Color(0xFF6256D9),
        foregroundColor: Colors.white,
        child: const Icon(Icons.add),
      ),
    );
  }
}
