import 'package:flutter/material.dart';
import 'package:flutter_mobx/flutter_mobx.dart';
import 'package:taskmanagementsystem/main.dart';
import 'package:taskmanagementsystem/models/task.dart';
import 'package:taskmanagementsystem/stores/task_store.dart';
import 'package:taskmanagementsystem/utils/constants.dart';
import 'package:taskmanagementsystem/views/credits_screen.dart';
import 'package:taskmanagementsystem/views/login_screen.dart';
import 'package:taskmanagementsystem/views/task_form_screen.dart';
import 'package:taskmanagementsystem/widgets/filter_chip.dart';
import 'package:taskmanagementsystem/widgets/search_bar.dart';
import 'package:taskmanagementsystem/widgets/task_card.dart';

class TaskListScreen extends StatefulWidget {
  const TaskListScreen({super.key});

  @override
  State<TaskListScreen> createState() => _TaskListScreenState();
}

class _TaskListScreenState extends State<TaskListScreen> {
  @override
  void initState() {
    super.initState();
    // Load tasks when screen is initialized
    if (userStore.currentUser != null) {
      taskStore.loadTasks(userStore.currentUser!);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text(AppStrings.tasksTitle),
        actions: [
          IconButton(
            icon: const Icon(Icons.info_outline),
            tooltip: 'Credits',
            onPressed: () {
              Navigator.push(
                context,
                MaterialPageRoute(builder: (context) => const CreditsScreen()),
              );
            },
          ),
          IconButton(
            icon: const Icon(Icons.logout),
            tooltip: 'Logout',
            onPressed: () async {
              await userStore.logout();
              if (context.mounted) {
                Navigator.pushAndRemoveUntil(
                  context,
                  MaterialPageRoute(builder: (context) => LoginScreen()),
                  (route) => false,
                );
              }
            },
          ),
        ],
      ),
      resizeToAvoidBottomInset: true,
      body: Column(
        children: [
          // Search bar
          CustomSearchBar(
            hintText: AppStrings.searchHint,
            onChanged: (query) => taskStore.updateSearchQuery(query),
            onClear: () => taskStore.updateSearchQuery(''),
          ),
          
          // Filters
          _buildFilters(),
          
          // Sort options
          _buildSortOptions(),
          
          // Statistics
          _buildStatistics(),
          
          // Task list
          Expanded(
            child: Observer(
              builder: (context) {
                if (taskStore.isLoading) {
                  return const Center(child: CircularProgressIndicator());
                }
                
                final tasks = taskStore.filteredTasks;
                
                if (tasks.isEmpty) {
                  return const Center(
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Icon(Icons.task, size: 64, color: Colors.grey),
                        SizedBox(height: 16),
                        Text(
                          AppStrings.noTasks,
                          style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                        ),
                        SizedBox(height: 8),
                        Text(
                          AppStrings.noTasksSubtitle,
                          style: TextStyle(fontSize: 14, color: Colors.grey),
                        ),
                      ],
                    ),
                  );
                }
                
                return ListView.builder(
                  itemCount: tasks.length,
                  itemBuilder: (context, index) {
                    final task = tasks[index];
                    return TaskCard(
                      task: task,
                      onToggleCompletion: () => taskStore.toggleTaskCompletion(task),
                      onEdit: () async {
                        await Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (context) => TaskFormScreen(task: task),
                          ),
                        );
                      },
                      onDelete: () {
                        // Show confirmation and delete task
                        _showDeleteConfirmation(context, task);
                      },
                    );
                  },
                );
              },
            ),
          ),
        ],
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () async {
          await Navigator.push(
            context,
            MaterialPageRoute(builder: (context) => const TaskFormScreen()),
          );
        },
        child: const Icon(Icons.add),
      ),
    );
  }

  Widget _buildFilters() {
    return Observer(
      builder: (context) {
        return Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16.0, vertical: 4.0),
          child: Wrap(
            spacing: 6.0,
            runSpacing: 2.0,
            children: [
              CustomFilterChip(
                label: AppStrings.all,
                selected: taskStore.filterPriority == null,
                onSelected: () => taskStore.updatePriorityFilter(null),
              ),
              CustomFilterChip(
                label: AppStrings.low,
                selected: taskStore.filterPriority == Priority.low,
                onSelected: () => taskStore.updatePriorityFilter(Priority.low),
              ),
              CustomFilterChip(
                label: AppStrings.medium,
                selected: taskStore.filterPriority == Priority.medium,
                onSelected: () => taskStore.updatePriorityFilter(Priority.medium),
              ),
              CustomFilterChip(
                label: AppStrings.high,
                selected: taskStore.filterPriority == Priority.high,
                onSelected: () => taskStore.updatePriorityFilter(Priority.high),
              ),
              const SizedBox(width: 8),
              CustomFilterChip(
                label: AppStrings.all,
                selected: taskStore.filterCompleted == null,
                onSelected: () => taskStore.updateCompletionFilter(null),
              ),
              CustomFilterChip(
                label: AppStrings.completedFilter,
                selected: taskStore.filterCompleted == true,
                onSelected: () => taskStore.updateCompletionFilter(true),
              ),
              CustomFilterChip(
                label: AppStrings.pendingFilter,
                selected: taskStore.filterCompleted == false,
                onSelected: () => taskStore.updateCompletionFilter(false),
              ),
            ],
          ),
        );
      },
    );
  }

  Widget _buildSortOptions() {
    return Observer(
      builder: (context) {
        return Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16.0, vertical: 4.0),
          child: Row(
            children: [
              const Text(AppStrings.sortBy),
              const SizedBox(width: 8),
              DropdownButton<SortOption>(
                value: taskStore.sortOption,
                items: const [
                  DropdownMenuItem(
                    value: SortOption.creationDate,
                    child: Text(AppStrings.sortCreationDate),
                  ),
                  DropdownMenuItem(
                    value: SortOption.deadline,
                    child: Text(AppStrings.sortDeadline),
                  ),
                  DropdownMenuItem(
                    value: SortOption.priority,
                    child: Text(AppStrings.sortPriority),
                  ),
                ],
                onChanged: (SortOption? value) {
                  if (value != null) {
                    taskStore.updateSortOption(value);
                  }
                },
              ),
            ],
          ),
        );
      },
    );
  }

  Widget _buildStatistics() {
    return Observer(
      builder: (context) {
        final stats = taskStore.taskStatistics;
        return Card(
          margin: const EdgeInsets.symmetric(horizontal: 16.0, vertical: 8.0),
          child: Padding(
            padding: const EdgeInsets.all(12.0),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceAround,
              children: [
                _buildStatItem(AppStrings.totalTasks, stats.total.toString(), Colors.blue),
                _buildStatItem(AppStrings.completedTasks, stats.completed.toString(), Colors.green),
                _buildStatItem(AppStrings.pendingTasks, stats.pending.toString(), Colors.orange),
              ],
            ),
          ),
        );
      },
    );
  }

  Widget _buildStatItem(String label, String value, Color color) {
    return Column(
      children: [
        Text(
          value,
          style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold, color: color),
        ),
        Text(
          label,
          style: const TextStyle(fontSize: 12, color: Colors.grey),
        ),
      ],
    );
  }

  void _showDeleteConfirmation(BuildContext context, Task task) {
    showDialog(
      context: context,
      builder: (BuildContext context) {
        return AlertDialog(
          title: const Text(AppStrings.confirmDelete),
          actions: [
            TextButton(
              onPressed: () => Navigator.of(context).pop(),
              child: const Text(AppStrings.no),
            ),
            TextButton(
              onPressed: () {
                taskStore.deleteTask(task.id);
                Navigator.of(context).pop();
                // Show snackbar
                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(content: Text(AppStrings.taskDeleted)),
                );
              },
              child: const Text(AppStrings.yes),
            ),
          ],
        );
      },
    );
  }
}