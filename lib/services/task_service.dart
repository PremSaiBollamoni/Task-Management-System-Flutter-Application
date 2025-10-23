import 'package:hive/hive.dart';
import 'package:taskmanagementsystem/models/task.dart';
import 'package:uuid/uuid.dart';

class TaskService {
  late Box<Task> _taskBox;

  // Initialize Hive box for tasks
  Future<void> init() async {
    _taskBox = await Hive.openBox<Task>('tasks');
  }

  // Get all tasks for a specific user
  Future<List<Task>> getTasks(String userId) async {
    final tasks = <Task>[];
    for (var task in _taskBox.values) {
      // In a real app, you would filter by userId
      // For simplicity in this workshop, we return all tasks
      tasks.add(task);
    }
    return tasks;
  }

  // Create a new task
  Future<Task> createTask(Task task, String userId) async {
    // Generate a unique ID for the task
    task.id = const Uuid().v4();
    task.createdAt = DateTime.now();
    task.updatedAt = DateTime.now();
    
    // In a real app, you would associate the task with the userId
    // For simplicity in this workshop, we'll just save the task
    
    await _taskBox.put(task.id, task);
    return task;
  }

  // Update an existing task
  Future<Task> updateTask(Task task) async {
    task.updatedAt = DateTime.now();
    await _taskBox.put(task.id, task);
    return task;
  }

  // Delete a task
  Future<void> deleteTask(String taskId) async {
    await _taskBox.delete(taskId);
  }

  // Close the Hive box
  Future<void> close() async {
    await _taskBox.close();
  }
}