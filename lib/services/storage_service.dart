import 'dart:convert';
import 'dart:html' as html;

import '../models/item_model.dart';

class StorageService {
  static const String usersKey = 'study_planner_users';
  static const String currentUserKey = 'study_planner_current_user';

  // Получение всех пользователей
  static Map<String, dynamic> getUsers() {
    final data = html.window.localStorage[usersKey];

    if (data == null) {
      return <String, dynamic>{};
    }

    return Map<String, dynamic>.from(jsonDecode(data));
  }

  // Сохранение пользователей
  static void saveUsers(Map<String, dynamic> users) {
    html.window.localStorage[usersKey] = jsonEncode(users);
  }

  // Регистрация
  static Future<String?> register(
    String name,
    String email,
    String password,
  ) async {
    final users = getUsers();

    final normalizedEmail = email.trim().toLowerCase();

    if (users.containsKey(normalizedEmail)) {
      return 'Пользователь с таким email уже существует';
    }

    users[normalizedEmail] = {
      'name': name.trim(),
      'password': password,
      'tasks': [],
    };

    saveUsers(users);

    html.window.localStorage[currentUserKey] = normalizedEmail;

    return null;
  }

  // Авторизация
  static Future<String?> login(String email, String password) async {
    final users = getUsers();

    final normalizedEmail = email.trim().toLowerCase();

    if (!users.containsKey(normalizedEmail)) {
      return 'Пользователь не найден';
    }

    if (users[normalizedEmail]['password'] != password) {
      return 'Неверный пароль';
    }

    html.window.localStorage[currentUserKey] = normalizedEmail;

    return null;
  }

  // Выход из аккаунта
  static Future<void> logout() async {
    html.window.localStorage.remove(currentUserKey);
  }

  // Проверка текущего пользователя
  static Future<String?> getCurrentUser() async {
    return html.window.localStorage[currentUserKey];
  }

  // Получение имени пользователя
  static Future<String> getUserName() async {
    final email = await getCurrentUser();

    if (email == null) {
      return 'Студент';
    }

    final users = getUsers();

    return users[email]?['name'] ?? 'Студент';
  }

  // Получение заданий пользователя
  static Future<List<Task>> getTasks() async {
    final email = await getCurrentUser();

    if (email == null) {
      return <Task>[];
    }

    final users = getUsers();

    if (!users.containsKey(email)) {
      return <Task>[];
    }

    final List<dynamic> data = users[email]['tasks'] ?? [];

    return data.map<Task>((item) {
      return Task.fromMap(Map<String, dynamic>.from(item as Map));
    }).toList();
  }

  static Future<void> saveTasks(List<Task> tasks) async {
    final email = await getCurrentUser();

    if (email == null) {
      return;
    }

    final users = getUsers();

    if (!users.containsKey(email)) {
      return;
    }

    users[email]['tasks'] = tasks.map((task) {
      return task.toMap();
    }).toList();

    saveUsers(users);
  }
}
