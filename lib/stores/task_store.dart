import 'package:mobx/mobx.dart';
import 'package:taskmanagementsystem/models/task.dart';
import 'package:taskmanagementsystem/models/user.dart';
import 'package:taskmanagementsystem/services/task_service.dart';

part 'task_store.g.dart';

class TaskStore = _TaskStore with _$TaskStore;

abstract class _TaskStore with Store {
  final TaskService _taskService;

  _TaskStore({required TaskService taskService}) : _taskService = taskService;

  @observable
  ObservableList<Task> tasks = ObservableList<Task>();

  @observable
  String searchQuery = '';

  @observable
  Priority? filterPriority;

  @observable
  bool? filterCompleted;

  @observable
  String? filterCategory;

  @observable
  SortOption sortOption = SortOption.creationDate;

  @observable
  bool isLoading = false;

  @observable
  String? errorMessage;

  // Initialize the store with tasks from local storage
  @action
  Future<void> loadTasks(User user) async {
    try {
      isLoading = true;
      errorMessage = null;
      final loadedTasks = await _taskService.getTasks(user.id);
      tasks = ObservableList.of(loadedTasks);
    } catch (error) {
      errorMessage = 'Failed to load tasks: ${error.toString()}';
    } finally {
      isLoading = false;
    }
  }

  // Create a new task
  @action
  Future<void> createTask(Task task, User user) async {
    try {
      isLoading = true;
      errorMessage = null;
      final newTask = await _taskService.createTask(task, user.id);
      tasks.add(newTask);
      _sortTasks();
    } catch (error) {
      errorMessage = 'Failed to create task: ${error.toString()}';
    } finally {
      isLoading = false;
    }
  }

  // Update an existing task
  @action
  Future<void> updateTask(Task task) async {
    try {
      isLoading = true;
      errorMessage = null;
      final updatedTask = await _taskService.updateTask(task);
      final index = tasks.indexWhere((t) => t.id == updatedTask.id);
      if (index != -1) {
        tasks[index] = updatedTask;
        _sortTasks();
      }
    } catch (error) {
      errorMessage = 'Failed to update task: ${error.toString()}';
    } finally {
      isLoading = false;
    }
  }

  // Delete a task
  @action
  Future<void> deleteTask(String taskId) async {
    try {
      isLoading = true;
      errorMessage = null;
      await _taskService.deleteTask(taskId);
      tasks.removeWhere((task) => task.id == taskId);
    } catch (error) {
      errorMessage = 'Failed to delete task: ${error.toString()}';
    } finally {
      isLoading = false;
    }
  }

  // Toggle task completion status
  @action
  Future<void> toggleTaskCompletion(Task task) async {
    task.isCompleted = !task.isCompleted;
    task.updatedAt = DateTime.now();
    await updateTask(task);
  }

  // Update search query
  @action
  void updateSearchQuery(String query) {
    searchQuery = query;
  }

  // Update priority filter
  @action
  void updatePriorityFilter(Priority? priority) {
    filterPriority = priority;
  }

  // Update completion filter
  @action
  void updateCompletionFilter(bool? completed) {
    filterCompleted = completed;
  }

  // Update category filter
  @action
  void updateCategoryFilter(String? category) {
    filterCategory = category;
  }

  // Update sort option
  @action
  void updateSortOption(SortOption option) {
    sortOption = option;
    _sortTasks();
  }

  // Get filtered and sorted tasks
  @computed
  List<Task> get filteredTasks {
    var result = tasks.toList();

    // Apply search filter
    if (searchQuery.isNotEmpty) {
      result = result.where((task) =>
          task.title.toLowerCase().contains(searchQuery.toLowerCase()) ||
          task.description.toLowerCase().contains(searchQuery.toLowerCase())).toList();
    }

    // Apply priority filter
    if (filterPriority != null) {
      result = result.where((task) => task.priority == filterPriority).toList();
    }

    // Apply completion filter
    if (filterCompleted != null) {
      result = result.where((task) => task.isCompleted == filterCompleted).toList();
    }

    // Apply category filter
    if (filterCategory != null && filterCategory!.isNotEmpty) {
      result = result.where((task) => task.category == filterCategory).toList();
    }

    // Sort tasks
    _sortTasks(result);

    return result;
  }

  // Get task statistics
  @computed
  TaskStatistics get taskStatistics {
    final total = tasks.length;
    final completed = tasks.where((task) => task.isCompleted).length;
    final pending = total - completed;
    return TaskStatistics(total: total, completed: completed, pending: pending);
  }

  // Sort tasks based on the current sort option
  void _sortTasks([List<Task>? tasksToSort]) {
    final listToSort = tasksToSort ?? tasks;
    
    switch (sortOption) {
      case SortOption.deadline:
        listToSort.sort((a, b) => a.deadline.compareTo(b.deadline));
        break;
      case SortOption.priority:
        listToSort.sort((a, b) => b.priority.index.compareTo(a.priority.index));
        break;
      case SortOption.creationDate:
        listToSort.sort((a, b) => b.createdAt.compareTo(a.createdAt));
        break;
    }
  }

  // Get all unique categories
  @computed
  List<String> get categories {
    final categorySet = <String>{};
    for (var task in tasks) {
      if (task.category.isNotEmpty) {
        categorySet.add(task.category);
      }
    }
    return categorySet.toList()..sort();
  }
}

// Enum for sort options
enum SortOption { creationDate, deadline, priority }

// Class for task statistics
class TaskStatistics {
  final int total;
  final int completed;
  final int pending;

  TaskStatistics({required this.total, required this.completed, required this.pending});
}