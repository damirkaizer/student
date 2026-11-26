import 'package:flutter/material.dart';

import '../models/item_model.dart';
import '../services/storage_service.dart';

import 'login_screen.dart';
import 'add_item_screen.dart';
import 'detail_screen.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  List<Task> tasks = [];
  String userName = 'Студент';
  bool loading = true;

  int get completedTasks => tasks.where((task) => task.isCompleted).length;

  @override
  void initState() {
    super.initState();
    loadData();
  }

  // Загрузка заданий
  Future<void> loadData() async {
    final loadedTasks = await StorageService.getTasks();
    final name = await StorageService.getUserName();

    if (!mounted) return;

    setState(() {
      tasks = loadedTasks;
      userName = name;
      loading = false;
    });
  }

  // Сохранение
  Future<void> saveData() async {
    await StorageService.saveTasks(tasks);
  }

  // Добавление задания
  Future<void> addTask() async {
    final newTask = await Navigator.push<Task>(
      context,
      MaterialPageRoute(builder: (_) => const AddItemScreen()),
    );

    if (newTask != null) {
      setState(() {
        tasks.add(newTask);
      });

      await saveData();
    }
  }

  // Открытие подробной информации
  Future<void> openDetails(Task task) async {
    final result = await Navigator.push<bool>(
      context,
      MaterialPageRoute(builder: (_) => DetailScreen(task: task)),
    );

    if (result == true) {
      setState(() {
        tasks.removeWhere((item) => item.id == task.id);
      });

      await saveData();
    }
  }

  // Изменение статуса
  Future<void> changeStatus(Task task, bool value) async {
    setState(() {
      task.isCompleted = value;
    });

    await saveData();
  }

  // Выход из аккаунта
  Future<void> logout() async {
    await StorageService.logout();

    if (!mounted) return;

    Navigator.pushAndRemoveUntil(
      context,
      MaterialPageRoute(builder: (_) => const LoginScreen()),
      (route) => false,
    );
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
        actions: [
          IconButton(
            onPressed: logout,
            icon: const Icon(Icons.logout),
            tooltip: 'Выйти из аккаунта',
          ),
        ],
      ),

      body: loading
          ? const Center(child: CircularProgressIndicator())
          : Column(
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
                      Text(
                        'Привет, $userName!',
                        style: const TextStyle(
                          color: Colors.white,
                          fontSize: 22,
                          fontWeight: FontWeight.bold,
                        ),
                      ),

                      const SizedBox(height: 15),

                      Text(
                        'Всего заданий: ${tasks.length}',
                        style: const TextStyle(
                          color: Colors.white,
                          fontSize: 16,
                        ),
                      ),

                      Text(
                        'Выполнено: $completedTasks',
                        style: const TextStyle(
                          color: Colors.white,
                          fontSize: 16,
                        ),
                      ),

                      const SizedBox(height: 15),

                      LinearProgressIndicator(
                        value: tasks.isEmpty
                            ? 0
                            : completedTasks / tasks.length,
                        backgroundColor: Colors.white30,
                        color: Colors.white,
                        minHeight: 8,
                      ),
                    ],
                  ),
                ),

                // Заголовок списка
                const Padding(
                  padding: EdgeInsets.symmetric(horizontal: 16),
                  child: Align(
                    alignment: Alignment.centerLeft,
                    child: Text(
                      'Мои задания',
                      style: TextStyle(
                        fontSize: 21,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                ),

                const SizedBox(height: 10),

                // Список
                Expanded(
                  child: tasks.isEmpty
                      ? const Center(
                          child: Text(
                            'У вас пока нет заданий.\n'
                            'Нажмите + чтобы добавить.',
                            textAlign: TextAlign.center,
                            style: TextStyle(fontSize: 17, color: Colors.grey),
                          ),
                        )
                      : ListView.builder(
                          itemCount: tasks.length,
                          itemBuilder: (context, index) {
                            final task = tasks[index];

                            return Card(
                              margin: const EdgeInsets.symmetric(
                                horizontal: 16,
                                vertical: 6,
                              ),
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(15),
                              ),
                              child: ListTile(
                                onTap: () => openDetails(task),

                                leading: Checkbox(
                                  value: task.isCompleted,
                                  activeColor: const Color(0xFF6256D9),
                                  onChanged: (value) {
                                    if (value != null) {
                                      changeStatus(task, value);
                                    }
                                  },
                                ),

                                title: Text(
                                  task.subject,
                                  style: const TextStyle(
                                    fontWeight: FontWeight.bold,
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

                                    Text('Дедлайн: ${task.deadline}'),
                                  ],
                                ),

                                trailing: const Icon(
                                  Icons.arrow_forward_ios,
                                  size: 16,
                                ),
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
