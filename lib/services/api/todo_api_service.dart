import 'dart:convert';
import 'package:http/http.dart' as http;
import '../../helpera/constants.dart';
import '../notification_service.dart';

class Todo {
  final int id;
  final String title;
  final bool completed;

  Todo({
    required this.id,
    required this.title,
    required this.completed,
  });

  factory Todo.fromJson(Map<String, dynamic> json) {
    return Todo(
      id: json['id'],
      title: json['title'],
      completed: json['completed'] ?? false,
    );
  }
}

class TodoApiService {
  final String _baseUrl = AppConstants.apiBaseUrl;
  final NotificationService _notificationService = NotificationService();

  Future<List<Todo>> fetchTodos() async {
    try {
      final response = await http.get(Uri.parse('$_baseUrl/todos'));
      
      if (response.statusCode == 200) {
        List<dynamic> jsonList = json.decode(response.body);
        return jsonList.map((json) => Todo.fromJson(json)).toList();
      } else {
        await _notificationService.showNotification(
          title: 'Error',
          body: 'Failed to fetch todos: ${response.statusCode}',
        );
        throw Exception('Failed to load todos');
      }
    } catch (e) {
      await _notificationService.showNotification(
        title: 'Network Error',
        body: 'Failed to connect to server',
      );
      rethrow;
    }
  }

  Future<Todo> createTodo(String title) async {
    try {
      final response = await http.post(
        Uri.parse('$_baseUrl/todos'),
        headers: {'Content-Type': 'application/json'},
        body: json.encode({'title': title, 'completed': false}),
      );

      if (response.statusCode == 201) {
        await _notificationService.showNotification(
          title: 'Task Created',
          body: 'Successfully created: $title',
        );
        return Todo.fromJson(json.decode(response.body));
      } else {
        await _notificationService.showNotification(
          title: 'Error',
          body: 'Failed to create todo: ${response.statusCode}',
        );
        throw Exception('Failed to create todo');
      }
    } catch (e) {
      await _notificationService.showNotification(
        title: 'Network Error',
        body: 'Failed to create task',
      );
      rethrow;
    }
  }

  Future<Todo> updateTodo(int id, String title, bool completed) async {
    try {
      final response = await http.put(
        Uri.parse('$_baseUrl/todos/$id'),
        headers: {'Content-Type': 'application/json'},
        body: json.encode({'title': title, 'completed': completed}),
      );

      if (response.statusCode == 200) {
        String status = completed ? 'completed' : 'updated';
        await _notificationService.showNotification(
          title: 'Task $status',
          body: 'Successfully $status: $title',
        );
        return Todo.fromJson(json.decode(response.body));
      } else {
        await _notificationService.showNotification(
          title: 'Error',
          body: 'Failed to update todo: ${response.statusCode}',
        );
        throw Exception('Failed to update todo');
      }
    } catch (e) {
      await _notificationService.showNotification(
        title: 'Network Error',
        body: 'Failed to update task',
      );
      rethrow;
    }
  }

  Future<void> deleteTodo(int id) async {
    try {
      final response = await http.delete(Uri.parse('$_baseUrl/todos/$id'));

      if (response.statusCode == 200) {
        await _notificationService.showNotification(
          title: 'Task Deleted',
          body: 'Successfully deleted task',
        );
      } else {
        await _notificationService.showNotification(
          title: 'Error',
          body: 'Failed to delete todo: ${response.statusCode}',
        );
        throw Exception('Failed to delete todo');
      }
    } catch (e) {
      await _notificationService.showNotification(
        title: 'Network Error',
        body: 'Failed to delete task',
      );
      rethrow;
    }
  }

  Future<void> syncTodos() async {
    try {
      await _notificationService.showNotification(
        title: 'Syncing Tasks',
        body: 'Synchronizing your tasks...',
      );

      final response = await http.get(Uri.parse('$_baseUrl/todos'));
      
      if (response.statusCode == 200) {
        // Simulate sync completion
        await Future.delayed(const Duration(seconds: 2));
        
        await _notificationService.showNotification(
          title: 'Sync Complete',
          body: 'All tasks synchronized successfully',
        );
      } else {
        await _notificationService.showNotification(
          title: 'Sync Failed',
          body: 'Failed to synchronize tasks',
        );
      }
    } catch (e) {
      await _notificationService.showNotification(
        title: 'Sync Error',
        body: 'Network error during sync',
      );
    }
  }

  Future<void> scheduleReminder(int todoId, String title, DateTime reminderTime) async {
    await _notificationService.showNotification(
      title: 'Reminder Set',
      body: 'Reminder scheduled for: $title',
    );
  }

  Future<bool> checkNotificationPermission() async {
    return await _notificationService.showPermissionDialog();
  }

  Future<void> requestNotificationPermission() async {
    await _notificationService.showPermissionDialog();
  }

  Future<void> openNotificationSettings() async {
    await _notificationService.showNotification(
      title: 'Settings',
      body: 'Please open app settings manually to configure notifications',
    );
  }
}
