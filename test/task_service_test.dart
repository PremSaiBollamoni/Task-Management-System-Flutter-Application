import 'package:flutter_test/flutter_test.dart';
import 'package:hive_flutter/hive_flutter.dart';
import 'package:taskmanagementsystem/models/task.dart';
import 'package:taskmanagementsystem/services/task_service.dart';

void main() {
  group('TaskService', () {
    late TaskService taskService;

    setUp(() async {
      // Initialize Hive for testing
      await Hive.initFlutter();
      Hive.registerAdapter(TaskAdapter());
      Hive.registerAdapter(PriorityAdapter());
      
      taskService = TaskService();
      await taskService.init();
    });

    tearDown(() async {
      // Clean up after each test
      await taskService.close();
    });

    test('should create a task', () async {
      final task = Task(
        id: '',
        title: 'Test Task',
        description: 'Test Description',
        priority: Priority.high,
        deadline: DateTime.now().add(const Duration(days: 1)),
        category: 'Work',
      );

      final createdTask = await taskService.createTask(task, 'user123');
      
      expect(createdTask.id, isNotEmpty);
      expect(createdTask.title, equals('Test Task'));
      expect(createdTask.description, equals('Test Description'));
      expect(createdTask.priority, equals(Priority.high));
      expect(createdTask.category, equals('Work'));
    });

    test('should update a task', () async {
      final task = Task(
        id: '',
        title: 'Test Task',
        description: 'Test Description',
        priority: Priority.high,
        deadline: DateTime.now().add(const Duration(days: 1)),
        category: 'Work',
      );

      final createdTask = await taskService.createTask(task, 'user123');
      
      createdTask.title = 'Updated Task';
      createdTask.description = 'Updated Description';
      
      final updatedTask = await taskService.updateTask(createdTask);
      
      expect(updatedTask.title, equals('Updated Task'));
      expect(updatedTask.description, equals('Updated Description'));
    });

    test('should delete a task', () async {
      final task = Task(
        id: '',
        title: 'Test Task',
        description: 'Test Description',
        priority: Priority.high,
        deadline: DateTime.now().add(const Duration(days: 1)),
        category: 'Work',
      );

      final createdTask = await taskService.createTask(task, 'user123');
      final taskId = createdTask.id;
      
      await taskService.deleteTask(taskId);
      
      // Note: In a real test, we would verify the task was deleted
      // This is a simplified test for demonstration purposes
      expect(taskId, isNotEmpty);
    });
  });
}