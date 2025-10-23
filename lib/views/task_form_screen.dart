import 'package:flutter/material.dart';
import 'package:flutter_mobx/flutter_mobx.dart';
import 'package:intl/intl.dart';
import 'package:taskmanagementsystem/main.dart';
import 'package:taskmanagementsystem/models/task.dart';
import 'package:taskmanagementsystem/utils/constants.dart';
import 'package:taskmanagementsystem/widgets/custom_button.dart';
import 'package:form_validator/form_validator.dart';

class TaskFormScreen extends StatefulWidget {
  final Task? task;

  const TaskFormScreen({super.key, this.task});

  @override
  State<TaskFormScreen> createState() => _TaskFormScreenState();
}

class _TaskFormScreenState extends State<TaskFormScreen> {
  final _formKey = GlobalKey<FormState>();
  late TextEditingController _titleController;
  late TextEditingController _descriptionController;
  late TextEditingController _categoryController;
  late DateTime _deadline;
  late Priority _priority;

  @override
  void initState() {
    super.initState();
    if (widget.task != null) {
      _titleController = TextEditingController(text: widget.task!.title);
      _descriptionController = TextEditingController(text: widget.task!.description);
      _categoryController = TextEditingController(text: widget.task!.category);
      _deadline = widget.task!.deadline;
      _priority = widget.task!.priority;
    } else {
      _titleController = TextEditingController();
      _descriptionController = TextEditingController();
      _categoryController = TextEditingController();
      _deadline = DateTime.now().add(const Duration(days: 1));
      _priority = Priority.medium;
    }
  }

  @override
  void dispose() {
    _titleController.dispose();
    _descriptionController.dispose();
    _categoryController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(widget.task == null ? AppStrings.addTaskTitle : AppStrings.editTaskTitle),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16.0),
        child: Form(
          key: _formKey,
          child: Column(
            children: [
              // Task title
              TextFormField(
                controller: _titleController,
                decoration: const InputDecoration(
                  labelText: AppStrings.taskTitleHint,
                  border: OutlineInputBorder(),
                ),
                validator: ValidationBuilder().required().build(),
              ),
              const SizedBox(height: 16),
              
              // Task description
              TextFormField(
                controller: _descriptionController,
                decoration: const InputDecoration(
                  labelText: AppStrings.taskDescriptionHint,
                  border: OutlineInputBorder(),
                ),
                maxLines: 3,
              ),
              const SizedBox(height: 16),
              
              // Priority selection
              DropdownButtonFormField<Priority>(
                value: _priority,
                decoration: const InputDecoration(
                  labelText: AppStrings.taskPriority,
                  border: OutlineInputBorder(),
                ),
                items: const [
                  DropdownMenuItem(
                    value: Priority.low,
                    child: Text(AppStrings.low),
                  ),
                  DropdownMenuItem(
                    value: Priority.medium,
                    child: Text(AppStrings.medium),
                  ),
                  DropdownMenuItem(
                    value: Priority.high,
                    child: Text(AppStrings.high),
                  ),
                ],
                onChanged: (Priority? value) {
                  if (value != null) {
                    setState(() {
                      _priority = value;
                    });
                  }
                },
              ),
              const SizedBox(height: 16),
              
              // Deadline selection
              ListTile(
                title: const Text(AppStrings.taskDeadline),
                subtitle: Text(DateFormat('MMM dd, yyyy').format(_deadline)),
                trailing: const Icon(Icons.calendar_today),
                onTap: _selectDeadline,
              ),
              const SizedBox(height: 16),
              
              // Category
              TextFormField(
                controller: _categoryController,
                decoration: const InputDecoration(
                  labelText: AppStrings.taskCategory,
                  border: OutlineInputBorder(),
                ),
              ),
              const SizedBox(height: 32),
              
              // Save button
              CustomButton(
                text: AppStrings.saveTask,
                onPressed: _saveTask,
              ),
              
              const SizedBox(height: 16),
              
              // Delete button (only for editing existing tasks)
              if (widget.task != null)
                CustomButton(
                  text: AppStrings.deleteTask,
                  onPressed: _deleteTask,
                  color: Colors.red,
                ),
            ],
          ),
        ),
      ),
    );
  }

  Future<void> _selectDeadline() async {
    final DateTime? picked = await showDatePicker(
      context: context,
      initialDate: _deadline,
      firstDate: DateTime.now(),
      lastDate: DateTime.now().add(const Duration(days: 365)),
    );
    if (picked != null && picked != _deadline) {
      setState(() {
        _deadline = picked;
      });
    }
  }

  Future<void> _saveTask() async {
    if (_formKey.currentState!.validate()) {
      if (widget.task != null) {
        // Update existing task
        final task = widget.task!;
        task.title = _titleController.text;
        task.description = _descriptionController.text;
        task.priority = _priority;
        task.deadline = _deadline;
        task.category = _categoryController.text;
        task.updatedAt = DateTime.now();
        
        await taskStore.updateTask(task);
      } else {
        // Create new task
        final newTask = Task(
          id: '',
          title: _titleController.text,
          description: _descriptionController.text,
          priority: _priority,
          deadline: _deadline,
          category: _categoryController.text,
        );
        
        await taskStore.createTask(newTask, userStore.currentUser!);
      }
      
      // Navigate back to task list
      Navigator.of(context).pop();
    }
  }

  void _deleteTask() {
    // Show confirmation dialog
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
              onPressed: () async {
                Navigator.of(context).pop(); // Close dialog
                await taskStore.deleteTask(widget.task!.id);
                Navigator.of(context).pop(); // Go back to task list
              },
              child: const Text(AppStrings.yes),
            ),
          ],
        );
      },
    );
  }
}